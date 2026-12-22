#!/usr/bin/env ruby

require 'json'
require 'json-schema'
require 'parallel'
require 'yaml'
require 'yalphabetize'


def json_to_yaml(json)
  JSON.parse(json).to_yaml
end

def yaml_to_json(yaml)
  JSON.parse(YAML.safe_load_file(yaml, permitted_classes: [Date]).to_json)
end

def to_relative_path(path)
  wiki_dir = File.expand_path('../', __dir__) + '/'
  return path.sub(wiki_dir, '')
end

def validate_json(schema, device_json, device_path)
  JSON::Validator.fully_validate(schema, device_json, :validate_schema => true).each do |message|
    puts to_relative_path(device_path) + ': ' + message
    at_exit { exit false }
    return false
  end

  return true
end

def validate_image(path, device_path, size)
  if !File.file?(path)
    puts "Missing image #{to_relative_path(path)} specified in #{to_relative_path(device_path)}"
    at_exit { exit false }
    return false
  end

  if File.extname(path) != ".png"
    puts "Invalid image #{to_relative_path(path)} extension specified in #{to_relative_path(device_path)}"
    at_exit { exit false }
    return false
  end

  resolution = File.binread(path, 24)[0x10..0x18].unpack('NN')

  if resolution[0] > size || resolution[1] > size
    puts "Image #{to_relative_path(path)} resolution #{resolution[0]}x#{resolution[1]} exceeds #{size}x#{size}"
    at_exit { exit false }
    return false
  end

  return true
end

def validate_peripherals(valid_peripherals, peripherals)
  return !peripherals.is_a?(Array) || peripherals == peripherals.sort_by { |x| valid_peripherals.index(x) }
end

def load_template(template_file)
  template_dir = File.expand_path('../scripts/templates', __dir__) + '/'
  return File.open(template_dir + template_file, 'r') { |file| file.read }
end

def validate_template(template, path, codename)
  if !File.file?(path)
    puts 'Missing file for ' + codename + ' at ' + path
    at_exit { exit false }
    return false
  end

  temp_codename = codename.sub(/_variant[0-9]+/, '')
  template_content = template.gsub('{codename}', temp_codename)
  file_content = File.open(path, 'r') { |file| file.read }
  # remove redirects from the file, because we want to allow them if necessary
  file_content.sub!(/^redirect_from:.+?( +- *[a-zA-Z0-9.\/]+$.)+/m, '')

  if variant = codename[/(variant[0-9]+)/]
    # We need to handle variant[0-9] in title and codename
    file_content.sub!('_' + variant, '')
    # ... and in the permalink
    file_content.sub!('/' + variant, '')
  end

  if not template_content == file_content
    puts to_relative_path(path) + ': Not generated from template'
    at_exit { exit false }
    return false
  end

  return true
end

def validate_no_whitespaces(path)
  File.readlines(path, chomp: true).all? { |line|
    line == line.rstrip
  }
end

def validate_yaml_lint(path)
  reader_class = Yalphabetize::Reader.new(path).to_ast
  order_checker_class = Yalphabetize::OrderCheckers::CapitalizedFirstThenAlphabetical
  return !Yalphabetize::OffenceDetector.new(reader_class, order_checker_class: order_checker_class).offences?
end

trap "SIGINT" do
  puts "Aborted by user"
  exit 130
end

schema_path = File.expand_path('schema-06.yml', __dir__)
schema = yaml_to_json(schema_path)
schema_valid_peripherals = schema['definitions']['valid_peripherals']['items']['enum']

sample_path = File.expand_path('../device_sample/sample.yml', __dir__)
sample_yaml = yaml_to_json(sample_path)
validate_json(schema, sample_yaml, sample_path)

wiki_dir = File.expand_path('../', __dir__) + '/'
device_dir = wiki_dir + '_data/devices/'
device_image_dir = wiki_dir + 'images/devices/'
device_image_small_dir = device_image_dir + 'small/'
pages = wiki_dir + 'pages/'
build_dir = pages + 'build/'
fw_update_dir = pages + 'fw_update/'
info_dir = pages + 'info/'
install_dir = pages + 'install/'
update_dir = pages + 'update/'
upgrade_dir = pages + 'upgrade/'

# load once, these are equal across all devices
build_template = load_template('build.md')
fw_update_template = load_template('fw_update.md')
info_template = load_template('info.md')
install_template = load_template('install.md')
update_template = load_template('update.md')
upgrade_template = load_template('upgrade.md')
variant_info_template = load_template('variant_info.md')
variant_upgrade_template = load_template('variant_upgrade.md')

Dir.glob(wiki_dir + '**/*.*').each do |filename|
  next if filename.start_with?(wiki_dir + ".jekyll-cache/")
  next if filename.start_with?(wiki_dir + "_site/")
  next if filename.start_with?(wiki_dir + "vendor/bundle/")
  next if filename.end_with?(".bmp")
  next if filename.end_with?(".ico")
  next if filename.end_with?(".jpg")
  next if filename.end_with?(".png")

  if IO.read(filename)[0::-1] != "\n"
    puts to_relative_path(filename) + ': Missing newline at the end of file'
    at_exit { exit false }
  end
end

Dir.glob(wiki_dir + '**/*.yml').each do |filename|
  next if filename == wiki_dir + "_config.yml"
  next if filename.start_with?(wiki_dir + "vendor/bundle/")

  if !validate_no_whitespaces(filename)
    puts to_relative_path(filename) + ': YAML document contains trailing whitespaces'
    at_exit { exit false }
  end

  if !validate_yaml_lint(filename)
    puts to_relative_path(filename) + ': YAML document is not linted properly, use yalphabetize -a'
    at_exit { exit false }
  end
end

if Parallel.map(Dir.entries(device_dir).sort) do |filename|
  ret = true
  device_path = device_dir + filename

  if File.file?(device_path)
    device_json = yaml_to_json(device_path)
    ret &= validate_json(schema, device_json, device_path)

    if device_json["current_branch"] != device_json["versions"].last
      puts to_relative_path(device_path) + ': current_branch must be the same as the last supported version'
      ret = false
    end

    if !device_json["maintainers"].empty? and device_json["custom_recovery_link"]
      puts to_relative_path(device_path) + ': custom_recovery_link cannot be used for a supported device'
      ret = false
    end

    if !device_json["maintainers"].empty? and device_json["uses_twrp"]
      puts to_relative_path(device_path) + ': uses_twrp cannot be used for a supported device'
      ret = false
    end

    if !validate_peripherals(schema_valid_peripherals, device_json["peripherals"])
      puts to_relative_path(device_path) + ': peripherals are not sorted, use sort_peripherals.py'
      ret = false
    end

    codename = filename.sub('.yml', '')
    test_file = codename + '.md'

    ret &= validate_template(build_template, build_dir + test_file, codename)
    ret &= validate_template(info_template, info_dir + test_file, codename)
    ret &= validate_template(install_template, install_dir + test_file, codename)
    ret &= validate_template(update_template, update_dir + test_file, codename)
    ret &= validate_template(upgrade_template, upgrade_dir + test_file, codename)

    if device_json["firmware_update"]
      ret &= validate_template(fw_update_template, fw_update_dir + test_file, codename)
    elsif File.file?(fw_update_dir + test_file)
      puts to_relative_path(device_path) + ': fw_update page exists, but firmware_update is unset'
      ret = false
    end

    if device_json["variant"]
      test_file = device_json["codename"] + ".md"
      ret &= validate_template(variant_info_template, info_dir + test_file, codename)
      ret &= validate_template(variant_upgrade_template, upgrade_dir + test_file, codename)
    end

    image = device_json["image"]
    ret &= validate_image(device_image_dir + image, device_path, 500)
    ret &= validate_image(device_image_small_dir + image, device_path, 150)
  end

  ret
end.any?(false)
  at_exit { exit false }
end
