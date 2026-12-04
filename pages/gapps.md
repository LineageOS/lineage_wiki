---
sidebar: home_sidebar
title: Google Apps
redirect_from: gapps.html
permalink: gapps/
---
Google Apps are the proprietary Google-branded applications that come pre-installed with most Android devices, such as the Play Store, Gmail, Maps, etc.
Due to licensing restrictions, these apps cannot come pre-installed with LineageOS and must be installed separately. The Google Apps are not required to
boot or run LineageOS, however many users find them beneficial to take full advantage of the Android ecosystem.

These apps have been packaged by developers independent of LineageOS, and download links have been provided for your convenience only. It is possible to perform
a "backup" of the Google Apps on your device and then "restore" them, but this does take additional steps which are not covered here.

The Google Apps packages are **not supported** in any way by LineageOS.

Looking for an open-source alternative? See our [microG guide]({{ "microg/" | relative_url }}).


## Installation

If you choose to install Google Apps they must be installed via recovery **immediately** after installing LineageOS. Exact steps vary, and as such, you should see your device's installation guide [here]({{ "devices/" | relative_url }}) for specific instructions.

{% include alerts/important.html content="If you reboot into LineageOS before installing Google Apps, you must factory reset and then install them, otherwise expect crashes.<br/>
This also applies when you experience issues and want to try an older or other package of these apps." %}

## Downloads

These packages are only dependent on your OS version and architecture, which can be found on each device specific info page in this wiki ([Device overview]({{ "devices/" | relative_url }})).

{% include alerts/warning.html content="Users often experience issues when deviating from the packages listed below. Be warned!" %}

### Mobile

|Version                   |Link                                                   |
|--------------------------|-------------------------------------------------------|
|LineageOS 24 (Android 17)|MindTheGapps ([ARM](https://github.com/MindTheGapps/17.0.0-arm/releases/latest), [ARM64](https://github.com/MindTheGapps/17.0.0-arm64/releases/latest))|
|LineageOS 23 (Android 16)|MindTheGapps ([ARM](https://github.com/MindTheGapps/16.0.0-arm/releases/latest), [ARM64](https://github.com/MindTheGapps/16.0.0-arm64/releases/latest))|
|LineageOS 22 (Android 15)|MindTheGapps ([ARM](https://github.com/MindTheGapps/15.0.0-arm/releases/latest), [ARM64](https://github.com/MindTheGapps/15.0.0-arm64/releases/latest))|
|LineageOS 21 (Android 14)|MindTheGapps ([ARM](https://github.com/MindTheGapps/14.0.0-arm/releases/latest), [ARM64](https://github.com/MindTheGapps/14.0.0-arm64/releases/latest))|
|LineageOS 20 (Android 13)|MindTheGapps ([ARM](https://github.com/MindTheGapps/13.0.0-arm/releases/latest), [ARM64](https://github.com/MindTheGapps/13.0.0-arm64/releases/latest))|
|LineageOS 19.1 (Android 12L)|MindTheGapps ([ARM](https://github.com/MindTheGapps/12.1.0-arm/releases/latest), [ARM64](https://github.com/MindTheGapps/12.1.0-arm64/releases/latest))|
|LineageOS 18.1 (Android 11)|MindTheGapps ([ARM](https://github.com/MindTheGapps/11.0.0-arm/releases/latest), [ARM64](https://github.com/MindTheGapps/11.0.0-arm64/releases/latest))|
|Older versions|[See here]({{ "gapps/old" | relative_url }})|
{: .table }

### Android TV

|Version                   |Link                                                   |
|--------------------------|-------------------------------------------------------|
|LineageOS 24 (Android 17)|MindTheGapps ([ARM](https://github.com/MindTheGapps/17.0.0-arm-ATV/releases/latest), [ARM64](https://github.com/MindTheGapps/17.0.0-arm64-ATV/releases/latest))|
|LineageOS 23 (Android 16)|MindTheGapps ([ARM](https://github.com/MindTheGapps/16.0.0-arm-ATV/releases/latest), [ARM64](https://github.com/MindTheGapps/16.0.0-arm64-ATV/releases/latest))|
|LineageOS 22 (Android 15)|MindTheGapps ([ARM](https://github.com/MindTheGapps/15.0.0-arm-ATV/releases/latest), [ARM64](https://github.com/MindTheGapps/15.0.0-arm64-ATV/releases/latest))|
|LineageOS 21 (Android 14)|MindTheGapps ([ARM](https://github.com/MindTheGapps/14.0.0-arm-ATV/releases/latest), [ARM64](https://github.com/MindTheGapps/14.0.0-arm64-ATV/releases/latest))|
|LineageOS 20 (Android 13)|MindTheGapps ([ARM](https://github.com/MindTheGapps/13.0.0-arm-ATV/releases/latest), [ARM64](https://github.com/MindTheGapps/13.0.0-arm64-ATV/releases/latest))|
|LineageOS 19.1 (Android 12L)|MindTheGapps ([ARM](https://github.com/MindTheGapps/12.1.0-arm-ATV/releases/latest), [ARM64](https://github.com/MindTheGapps/12.1.0-arm64-ATV/releases/latest))|
|LineageOS 18.1 (Android 11)|MindTheGapps ([ARM](https://github.com/MindTheGapps/11.0.0-arm-ATV/releases/latest), [ARM64](https://github.com/MindTheGapps/11.0.0-arm64-ATV/releases/latest))|
|Older versions|[See here]({{ "gapps/old" | relative_url }})|
{: .table }

#### (Android TV only) GApps Variants
Android TV MindTheGapps packages have three variants `full`, `minimal` and `gtv`:

* `full` includes the Google Android TV (note, not Google TV) launcher and recommendations applications.
* `minimal` does not replace the included launcher or recommendations, by default LineageOS ATV builds utilize an Android 10 era non-GMS launcher.
* `gtv` (LineageOS 24 and newer) provides the Google TV experience, replacing the included launcher and screensaver with the Google TV launcher and ambient screensaver, and adding Google TV's kids profile support.

{% include alerts/note.html content="Most shipping devices fit any of these packages, they  exist to provide users the option of choosing between Google's Android TV launcher/recommendations, Google TV, or opt-ing out of Google's launcher entirely. If your device reports it lacks the space to install the `full` or `gtv` packages, please try the `minimal` version." %}
