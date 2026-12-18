## Installing correct firmware

{% include alerts/important.html content="LineageOS requires ColorOS 11 H.15 firmware. Install it even if your device already runs it." %}
1. Download ColorOS 11 H.15 package via wget\aria2:
    * PAFM00: [PAFM00_11_H.15](https://gauss-componentotacostmanual-cn.allawnfs.com/remove-7736daba8708d75f82ad738188a6644c/component-ota/21/12/15/8ab277d34a17438f82eb25e9f342267d.zip)
2. If you are not in recovery, reboot into recovery:
    * {{ device.recovery_boot }}
3. Flash ColorOS package:
    * On device, select "Apply update", then "Apply from ADB" to begin sideload.
    * On PC, sideload package using: `adb -d sideload /path/to/zip`
    {% include alerts/note.html content="The firmware package is signed by OPPO, but isn't signed with LineageOS's official key, and therefore when it is sideloaded, Lineage Recovery will present a screen that says `Signature verification failed`, this is expected, please click `Yes`." %}
    {% include alerts/warning.html content="This step may take up to 10 minutes, please ensure your USB connection/power source isn't interrupted during this time." %}
4. Once it has finished, return to main menu. **Do not reboot to system**, ColorOS would replace Lineage Recovery. Continue with next step.
