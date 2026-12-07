## Forcibly unlocking the bootloader

This generation of Amlogic device includes a unique boot mode called "Burn Mode", which we will be utilizing to forcibly unlock the device's bootloader.
`aml-flash-tool` is Radxa's wrapper script for Amlogic's official `update` tool, which allows interfacing with burn mode. It's only available for Linux, though a VM will suffice.

{% include alerts/warning.html content="Please note that both `aml-flash-tool` and `update` are known to be somewhat finicky on specific host platforms (e.g. AMD machines). If you encounter any failures while flashing, return to step 2 and try again." %}

 1. Run the following command to ascertain the device's current bootloader lock state:
 ```
 fastboot getvar unlocked
 ```
 2. If your device reports `unlocked: yes`, skip the remaining steps on this page, and proceed to the next page, "Flashing the firmware partitions".
 3. If your device reports `unlocked: no`, power off the device, and boot it into burn mode by holding the side-button on the device while connecting the device to USB on your host machine, as well as power if your device has a dedicated DC barrel jack. If your device shows a "Fastboot" screen when long pressing the side-button, continue holding the button, do not release it. If you released the button early, power-cycle and unplug the device from USB/Power, then repeat this step while holding the side-button even after "Fastboot" appears on screen.
 4. Run the following commands on your host machine:
 ```
 wget https://github.com/khadas/utils/raw/master/aml-flash-tool/tools/linux-x86/update
 chmod +x update
 sudo ./update bulkcmd "setenv lock 10100000"
 sudo ./update bulkcmd "saveenv"
 sudo ./update bulkcmd "reboot bootloader"
 rm ./update
 ```
 The output should look similar to the following:
 ```
 AmlUsbBulkCmd[setenv lock 10101000]
 [AmlUsbRom]Inf:bulkInReply success
 AmlUsbBulkCmd[saveenv]
 [AmlUsbRom]Inf:bulkInReply success
 AmlUsbBulkCmd[reboot bootloader]
 [AmlUsbRom]Err:return len=0 < strLenBusy 11
 [AmlUsbRom]Inf:bulkInReply
 ERR: AmlUsbBulkCmd failed!
 ```
    {% include alerts/note.html content="Please note that the failure of the final command is expected, and your device should now be booted into fastboot mode." %}
 5. Re-run the following command to ascertain the device's current bootloader lock state:
 ```
 fastboot getvar unlocked
 ```
 {% include alerts/warning.html content="Please only proceed if the status returns are `unlocked: yes`, if for some reason at this point it does not, please re-run the above to confirm it ran successfully. If it looks to have succeeded but reports `unlocked: no`, your device likely is not bootloader unlockable and you cannot run LineageOS." %}

{% include templates/device_specific/before_recovery_install_g12_firmware.md %}
