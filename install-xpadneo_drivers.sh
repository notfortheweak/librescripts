#!/bin/bash
sudo apt update && sudo apt install -y git dkms linux-headers-$(uname -r) bluez
sudo apt update && sudo apt install -y git dkms build-essential linux-headers-$(uname -r) cabextract curl libarchive-tools
git clone https://github.com/atar-axis/xpadneo.git
cd xpadneo
sudo ./install.sh
cd ~/
git clone https://github.com/dlundqvist/xone
cd xone
sudo make install
sudo ./install.sh --release
sudo xone-get-firmware.sh
sudo systemctl reboot -i
