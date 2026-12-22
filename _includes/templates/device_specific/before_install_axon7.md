## Firmware requirements

{% include alerts/tip.html content="The steps below only need to be run once per device. Since the stock bootloader lacks `fastboot` support it is necessary to first install a custom aboot using edl" %}

These instructions will only work on devices that have been correctly updated to Treble-enabled firmware packages. Follow the below preparations if you are coming from the stock firmware:

1. Follow the instructions found on [XDA forums](https://xdaforums.com/t/guide-treble-axon-7-custom-oreo-rom-installation-for-newbies-2018-08-05.3786693/) to upgrade to Treble-enabled firmware with unlocked bootloader.
2. Once you have the device booted, flash appropriate firmware for your device model via the included TWRP recovery.
    - **A2017** (China): [A2017-O-B23-MODEM.zip](https://archive.org/download/zte-axon7-files/A2017-O-B23-MODEM.zip)
    - **A2017U** (North American): [A2017U-O-B20-MODEM.zip](https://archive.org/download/zte-axon7-files/A2017U-O-B20-MODEM.zip)
    - **A2017G** (European / Global): [A2017G-O-B04-MODEM.zip](https://archive.org/download/zte-axon7-files/A2017G-O-B04-MODEM.zip)
