#!/bin/zsh
clear

echo "hello. welcome to qwerty. put a device below."
read device
echo "you have selected a $device."

case "$device" in
  ps1|ps2|PS1|PS2)
    echo "for ps1 and 2, burn a file on it."
    ;;
esac
