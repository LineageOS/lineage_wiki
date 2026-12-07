## Flashing the firmware partitions

{% include alerts/warning.html content="This platform requires the bootloader, dtb, and dtbo partitions to be flashed for recovery to work properly. The process to do so is described below." %}

1. Download `dtb.img` and `dtbo.img` from [here](https://download.lineageos.org/devices/{{ device.codename }}).
2. Extract `bootloader.img` from the latest installation zip for your device, which can also be found [here](https://download.lineageos.org/devices/{{ device.codename }}).
3. If your device is not already in bootloader mode, reboot into it:
    * {{ device.download_boot }}
{% include alerts/warning.html content="Please note, you are flashing the bootloader image below, not the boot image! Flashing boot.img to the bootloader partition will result in a brick!" %}
4. Flash the downloaded image files to your device by running:
```
fastboot flash bootloader bootloader.img
fastboot flash bootloader-boot0 bootloader.img
fastboot flash bootloader-boot1 bootloader.img
fastboot flash dtb dtb.img
fastboot flash dtbo dtbo.img
```
5. Reboot to bootloader mode:
```
fastboot reboot bootloader
```
{% include alerts/note.html content="Please note that most devices will be able to navigate in recovery mode by pressing the <kbd>Pairing Button</kbd> to cycle through the on-screen options, and long-pressing the <kbd>Pairing Button</kbd> to select an option. However, if your device has a remote that communicates via Infrared (IR), the on-device button may not function correctly to change selection/select items in the recovery menu. If you hit this, please try utilizing your IR remote's <kbd>DPAD Keys</kbd> to change selection, and the <kbd>Power Button</kbd> to select an item." %}
