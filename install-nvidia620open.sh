#!/bin/bash
sudo add-apt-repository multiverse
sudo apt update && sudo apt install linux-headers-$(uname -r)
sudo apt update && sudo ubuntu-drivers list
sudo apt update && sudo apt install nvidia-utils-620
sudo ubuntu-driverse install nvidia:620-open
sudo apt-mark hold $(dpkg -l | awk '/^ii.*(nvidia|libnvidia).*620/ {print $2}')
sudo apt-mark hold nvidia-utils-620
sudo apt install nvidia-smi
apt-mark showhold
dpkg -l | grep -E 'nvidia-driver|nvidia-dkms'

while true; do
    read -rp "Action before reboot: [r]eboot now, [a]bort: " choice
    case "${choice,,}" in
        r)
            echo "Rebooting..."
            sudo systemctl reboot -i
            break
            ;;
        a)
            echo "Reboot aborted."
            exit 0
            ;;
        *)
            echo "Invalid option. Enter r, s, or a."
            ;;
    esac
done
