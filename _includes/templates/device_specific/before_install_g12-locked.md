{% assign device = site.data.devices[page.device] %}

## Firmware Requirements

{%- if device.codename == "dopinder" %}

These instructions will only work on devices that have not yet been updated past the April 2024 Security Patch Level to the August 2024 OTA or later. Downgrading to older builds is not possible.

{% capture not_setup %}If you have not yet set up your device, **do not** set it up to check the version or to toggle OEM unlock, as the setup process forcibly updates the device. Instead, skip the next page, and go directly to [Forcibly unlocking the bootloader]({{ device | device_link: "install" | relative_url }}#forcibly-unlocking-the-bootloader).{% endcapture %}
{% include alerts/warning.html content=not_setup %}

Otherwise, check which applies to your device:

* **Bootloader already unlocked** (`fastboot getvar unlocked` reports `unlocked: yes`): continue to the next page.
* **April 2024 Security Patch Level or older**: continue to the next page. You can check this in the Settings application under "System", "About", labeled "Security Patch Level".
* **August 2024 OTA or later**: your device cannot be bootloader unlocked, and you cannot run LineageOS on it.
{%- else %}

Some firmware builds for this device do not allow the bootloader to be unlocked through official means.

* **Bootloader already unlocked** (`fastboot getvar unlocked` reports `unlocked: yes`): continue to the next page.
* **Otherwise**: continue to the next page, and try to unlock the bootloader there. If that fails, skip ahead to [Forcibly unlocking the bootloader]({{ device | device_link: "install" | relative_url }}#forcibly-unlocking-the-bootloader).
{%- endif %}
