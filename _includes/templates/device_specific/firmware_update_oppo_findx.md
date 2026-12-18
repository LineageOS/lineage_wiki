{% include alerts/warning.html content="Make sure to download the exact firmware for your model. Installing the wrong firmware may brick your device." %}

1. Download the required firmware for your model:
{%- for el in device.before_install_device_variants %}
   - {{ el.device }} - [{{ el.firmware }}]({{ el.download_link }})
{%- endfor %}
2. Follow the official OPPO instructions to restore your device to the downloaded stock firmware before proceeding with the LineageOS installation.
