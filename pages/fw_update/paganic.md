---
sidebar: home_sidebar
title: Update firmware on paganic
folder: fw_update
permalink: /devices/paganic/fw_update/
device: paganic
---
{% assign device = site.data.devices[page.device] %}
{% capture path %}templates/device_specific/{{ device.firmware_update }}.md{% endcapture %}
{% include {{ path }} %}
