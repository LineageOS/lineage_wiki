## Verifying the bootloader is unlocked

1. Connect the device to your PC via USB if it isn't already, and boot it into bootloader mode:
    * {{ device.download_boot }}
2. Run the following command to check the device's bootloader lock state:
```
fastboot getvar unlocked
```
{% include alerts/warning.html content="Only proceed if this reports `unlocked: yes`. If it reports `unlocked: no`, go back to the Unlocking the bootloader page and re-run the unlock method that matches your device's Security Patch Level." %}

{% include templates/device_specific/g12_firmware.md %}
