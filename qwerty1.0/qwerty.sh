#!/bin/sh
clear

echo "=================================================="
echo "             Welcome to qwerty v1.0"
echo "=================================================="
echo "Supported: PS1, PS2, PSP, Wii, 3DS, Switch, Zune HD"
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
  psp)
    echo "You selected: PSP"
    echo "Method: Memory Stick / Custom Firmware (copy files directly to the Memory Stick Duo)."
    ;;
  wii)
    echo "You selected: Wii"
    echo "Method: SD Card - LetterBomb / ModMii (uses a standard SD card and DNS/MAC exploit)."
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
  *)
    echo "Device '$device' is not listed yet or compatibility is unknown."
    ;;
esac
