#!/bin/sh
clear

echo "=================================================================================="
echo "                             Welcome to qwerty v1.0"
echo "=================================================================================="
echo "Supported: PS1, PS2, PS3, PSP, Wii, Wii U, 3DS, Switch, Zune HD, PS Vita, Xbox 360"
echo ""
printf "Put a device below: "
read device

# Convert input to lowercase so PS1, ps1, or Ps1 all work
clean_device=$(echo "$device" | tr '[:upper:]' '[:lower:]')

echo ""
case "$clean_device" in
  ps1)
    echo "You selected: PS1"
    echo "Method: Burn a file / disc exploit (requires a CD-R burn or compatible softmod disc)."
    ;;
  ps2)
    echo "You selected: PS2"
    echo "Method: Burn a file / FreeMcBoot (burn a bootable DVD or install onto a memory card)."
    ;;
  ps3|"playstation 3")
    echo "You selected: PS3"
    echo "Method: PS3HEN / CFW (install HFW/CFW via USB drive and browser exploit; CFW works on Fat & early Slims, while HEN works on all models)."
    ;;
  psp)
    echo "You selected: PSP"
    echo "Method: Memory Stick / Custom Firmware (copy files directly to the Memory Stick Duo)."
    ;;
  wii)
    echo "You selected: Wii"
    echo "Method: SD Card - LetterBomb / ModMii (uses a standard SD card and DNS/MAC exploit)."
    ;;
  wiiu|"wii u")
    echo "You selected: Wii U"
    echo "Method: Aroma / Tiramisu (uses an SD card and web browser exploit to install persistent custom firmware)."
    ;;
  3ds)
    echo "You selected: 3DS"
    echo "Method: SD Card - Custom Firmware (requires an SD/microSD card and PC file transfer)."
    ;;
  switch|"nintendo switch")
    echo "You selected: Nintendo Switch"
    echo "Method: RCM Jig / SD Card (depends on serial number - unpatched V1 units only)."
    ;;
  zune|"zune hd"|zunehd)
    echo "You selected: Zune HD"
    echo "Method: OpenZDK / Liberate (deploy via Zune Desktop software / DeployKit on Windows to unlock Windows CE Explorer & run homebrew apps)."
    ;;
  vita|"ps vita"|psvita)
    echo "You selected: PS Vita"
    echo "Method: HENkaku / Enso (uses the USB/FTP feature in VitaShell to transfer .vpk files to the Vita)."
    ;;
  xbox360|"xbox 360"|360)
    echo "You selected: Xbox 360"
    echo "Method: RGH / JTAG / BadUpdate (requires soldering a glitch chip or running a USB hypervisor exploit depending on motherboard revision; Winchester models are incompatible with RGH)."
    ;;
  *)
    echo "Device '$device' is not listed yet or compatibility is unknown."
    ;;
esac
