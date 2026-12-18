---
sidebar: home_sidebar
title: Update firmware on findx
folder: fw_update
permalink: /devices/findx/fw_update/
device: findx
---
{% assign device = site.data.devices[page.device] %}
{% capture path %}templates/device_specific/{{ device.firmware_update }}.md{% endcapture %}
{% include {{ path }} %}
