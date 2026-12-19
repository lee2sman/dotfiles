#!/bin/sh

# Switches keyboard to dvorak for this session
setxkbmap -layout "us" -variant "dvorak"

# reminder note!
echo "Set wifi up if needed..." \n
sleep 1

echo "Updating packages list." \n
sudo apt update

echo "Upgrade packages." \n
sudo apt upgrade

# Installing my programs
echo "Installing my default programs (will fail and stop installing if a program is not found)..." \n
sudo apt git i3 dmenu polybar fish pandoc mplayer sox ffmpeg vlc rsync xclip chafa netsurf dillo espeak-ng batcat ffmpeg fastfetch curl offpunk w3m links kitty pulseaudio-utils volumeicon-alsa upower love imagemagick filezilla fzf yt-dlp pipx nautilus

echo "Installing ulauncher"
sudo add-apt-repository universe -y && sudo add-apt-repository ppa:agornostal/ulauncher -y && sudo apt update && sudo apt install ulauncher

echo "Installing font awesome 6 font icons for use by polybar" \n
sudo apt install fonts-font-awesome

echo "Changing default shell to fish..." \n
chsh -s $(which fish)

echo "Programs installed. Default shell changed to fish. Logout and back in or restart for changes to take effect..." \n

echo "Install tldr man pages"
pipx install tldr

# Change default xterm font size to 14 monospace
cat .Xresources >> ~/.Xresources

# Copy config settings - this is my special sauce
echo "Copying over my config files..." \n
sudo cp -r config/* ~/.config/

echo "You should now shutdown and restart your computer for changes to take full effect."
