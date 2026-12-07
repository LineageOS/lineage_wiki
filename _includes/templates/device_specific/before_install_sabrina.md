## Unlocking the bootloader

{% include alerts/note.html content="The steps below only need to be run once per device." %}
{% include alerts/warning.html content="Unlocking the bootloader will erase all data on your device!
Before proceeding, ensure the data you would like to retain is backed up to your PC and/or your Google account, or equivalent." %}
{% include alerts/warning.html content="These instructions are mandatory, and not following them, or not following them correctly may brick your device." %}

This device's bootloader cannot be unlocked through official means. Instead, it is unlocked using an exploit, and which exploit you need depends on the firmware your device is currently running.

Check your device's Security Patch Level in the Settings application under "System", "About", labeled "Security Patch Level", then follow **only one** of the next two pages:

* **February 2021 or older**: follow the next page, "Unlock method 1".
* **Newer than February 2021, up to and including August 2026**: skip the next page, and follow "Unlock method 2". This method requires updating to one of two specific supported builds, described on that page.
* **Newer than August 2026**: your device cannot be unlocked, and you cannot run LineageOS on it.

{% include alerts/note.html content="Downgrading to older firmware is not possible, so if your device is too new, it cannot be unlocked." %}

### Unlock method 1 (February 2021 or older)

{% include alerts/note.html content="Only follow this page if your device's Security Patch Level is February 2021 or older. Otherwise, skip ahead to the next page." %}

1. Unplug the device from your PC.
2. Run `sudo apt install libusb-dev` and enter your sudo password.
3. Run `git clone https://github.com/oddsolutions/sabrina-unlock && cd sabrina-unlock`.
4. Hold the <kbd>Pairing Button</kbd> located on the rear of the device's case, and plug the device into your PC via USB-C.
   The host should see a new USB device connection in dmesg like this one:
```
[10504.840173] usb 1-4.3.1: new high-speed USB device number 16 using xhci_hcd
[10504.979469] usb 1-4.3.1: New USB device found, idVendor=1b8e, idProduct=c003, bcdDevice= 0.20
[10504.979495] usb 1-4.3.1: New USB device strings: Mfr=1, Product=2, SerialNumber=0
[10504.979514] usb 1-4.3.1: Product: GX-CHIP
[10504.979525] usb 1-4.3.1: Manufacturer: Amlogic
```
5. Release the button once the device has been detected by the host computer.
6. Run `./unlock.sh` and enter your sudo password when asked.
7. Follow the instructions `unlock.sh` presents you with.
8. Once fastbootd reports "Unlocked", your bootloader is unlocked. Skip the next page, and continue to "Verifying the bootloader is unlocked".

### Unlock method 2 (March 2021 through August 2026)

{% include alerts/note.html content="Only follow this page if your device's Security Patch Level is newer than February 2021, up to and including August 2026. If you already unlocked using method 1, skip this page." %}

This method only supports two specific firmware builds. Before continuing, your device must be running one of:

* `UTTC.250917.004` (Security Patch Level: 2025-10-01)
* `UTTA.260813.002` (Security Patch Level: 2026-08-01)

If your device is already on one of these builds, skip ahead to the numbered steps below. Otherwise, manually update it to `UTTC.250917.004` via ADB sideload:

{% include alerts/warning.html content="Do not install updates offered in Settings to reach these builds, as they may update your device past `UTTA.260813.002` (August 2026). Newer firmware cannot be unlocked, and downgrading is not possible." %}

1. Download the `UTTC.250917.004` OTA package from [here](https://android.googleapis.com/packages/ota-api/package/0d0a14a015085ddff485765a28559bcd858d3018.zip).
2. Enable [USB debugging]({{ "adb_fastboot_guide.html#setting-up-adb" | relative_url }}) on your device, and connect it to your PC via USB-C.
3. Reboot the device into recovery mode by running:
```
adb -d reboot recovery
```
4. Once the device boots into recovery, long-press the <kbd>Pairing Button</kbd> to show the recovery menu. Then press the <kbd>Pairing Button</kbd> to move through the options until "Apply update from ADB" is highlighted, and long-press it to select it.
5. Once the device is waiting for the update, run:
```
adb -d sideload 0d0a14a015085ddff485765a28559bcd858d3018.zip
```
6. Once the sideload completes, select "Reboot system now" and let the device boot fully.
7. Check the build number in the Settings application under "System", "About", and confirm it is `UTTC.250917.004`.

Once your device is on a supported build, unlock it:

1. Confirm your device is on `UTTC.250917.004` or `UTTA.260813.002`, as described above.
2. Enable [USB debugging]({{ "adb_fastboot_guide.html#setting-up-adb" | relative_url }}) on your device.
3. Unplug the device from your PC.
4. Run `git clone https://github.com/oddsolutions/sabrina-unlock-v2 && cd sabrina-unlock-v2`.
5. Hold the <kbd>Pairing Button</kbd> located on the rear of the device's case, and plug the device into your PC via USB-C.
   The host should see a new USB device connection in dmesg like this one:
```
[171595.275034] usb 3-2.4.3: new high-speed USB device number 56 using xhci_hcd
[171595.399257] usb 3-2.4.3: New USB device found, idVendor=18d1, idProduct=d001, bcdDevice= 2.23
[171595.399265] usb 3-2.4.3: New USB device strings: Mfr=1, Product=2, SerialNumber=3
[171595.399266] usb 3-2.4.3: Product: sabrina_prod_stable
[171595.399267] usb 3-2.4.3: Manufacturer: droidlogic
[171595.399268] usb 3-2.4.3: SerialNumber: 27131HFDD71S08
```
6. Release the button once the device has been detected by the host computer.
7. Run `sudo ./unlock.sh` and enter your sudo password when asked.
8. Follow the instructions `unlock.sh` presents you with.
9. Once fastboot reports "Unlocked", your bootloader is unlocked. Continue to the next page.
