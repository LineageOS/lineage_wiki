---
sidebar: home_sidebar
title: Update firmware on cepheus
folder: fw_update
permalink: /devices/cepheus/fw_update/
device: cepheus
---
{% assign device = site.data.devices[page.device] %}
{% capture path %}templates/device_specific/{{ device.firmware_update }}.md{% endcapture %}
{% include {{ path }} %}
