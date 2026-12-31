#!/bin/sh

arch() {
	sudo sed -i 's/timeout.*/timeout 1/' /boot/loader/loader.conf
	sudo sed -i 's/LOGIN_TIMEOUT.*/LOGIN_TIMEOUT 0/' /etc/login.defs
	sudo sed -i '/#\[multilib\]/,+1s/^#//' /etc/pacman.conf
	sudo pacman -Syu --needed --noconfirm archlinux-keyring
	sudo pacman -S --noconfirm 7zip
	sudo pacman -S --noconfirm aerc atool
	sudo pacman -S --noconfirm base-devel bat bc bluetui bluez-utils brightnessctl btop
	sudo pacman -S --noconfirm chafa cmus cups
	sudo pacman -S --noconfirm dante docker docker-compose
	sudo pacman -S --noconfirm evtest exfatprogs eza
	sudo pacman -S --noconfirm f3d fastfetch fcitx5-chinese-addons fcitx5-im fcitx5-mozc fd ffmpegthumbnailer firefox fontforge fortune-mod fuse fzf
	sudo pacman -S --noconfirm gamescope git git-delta glow gvim
	sudo pacman -S --noconfirm imagemagick impala
	sudo pacman -S --noconfirm jq
	sudo pacman -S --noconfirm keepassxc keyd
	sudo pacman -S --noconfirm lazydocker less lf libnotify libreoffice-fresh lolcat
	sudo pacman -S --noconfirm man-db matugen mpv
	sudo pacman -S --noconfirm openssh
	sudo pacman -S --noconfirm pass perl-image-exiftool polkit poppler python-mutagen
	sudo pacman -S --noconfirm rclone ripgrep
	sudo pacman -S --noconfirm sing-box smbclient steam
	sudo pacman -S --noconfirm tesseract tesseract-data-eng tesseract-data-jpn tesseract-data-kor translate-shell
	sudo pacman -S --noconfirm udiskie unrar unzip
	sudo pacman -S --noconfirm w3m wiremix wireplumber
	sudo pacman -S --noconfirm yt-dlp
	sudo pacman -S --noconfirm zathura-pdf-poppler zoxide
	sudo pacman -S --noconfirm bluez lib32-mesa lib32-vulkan-icd-loader mesa pipewire pipewire-alsa pipewire-jack pipewire-pulse vulkan-icd-loader # driver
	sudo pacman -S --noconfirm noto-fonts-cjk noto-fonts-emoji ttf-liberation ttf-noto-nerd ttf-terminus-nerd # font
	sudo pacman -S --noconfirm lib32-vulkan-radeon rocm-hip-runtime vulkan-radeon # amd
	sudo pacman -S --noconfirm intel-media-driver lib32-vulkan-intel libvpl vpl-gpu-rt vulkan-intel # intel
	sudo pacman -S --noconfirm awww cliphist foot fuzzel grim hypridle hyprland hyprlock kanshi mako mangowm niri qt6-wayland satty slurp swaybg umbriel waybar wl-clipboard wl-mirror wlr-randr xwayland-satellite # wayland
	sudo pacman -S --noconfirm clipmenu dunst maim nsxiv numlockx unclutter xclip xcompmgr xdg-desktop-portal-gtk xdo xfce4 xorg-server xorg-xinit xorg-xinput xorg-xrandr xscreensaver xwallpaper # xorg
	sudo systemctl enable bluetooth.service
	sudo systemctl enable cups.service
	sudo systemctl enable docker.service
	sudo systemctl enable keyd.service
	sudo gpasswd -a $USER uucp
	sudo usermod -aG docker $USER
	mkdir -p ~/.local/src
	cd ~/.local/src && git clone https://aur.archlinux.org/yay.git && cd yay && GOPROXY="direct" makepkg -si
	cd ~/.local/src && git clone https://github.com/yahngming/dot && cd dot && bash .local/bin/dot
	cd ~/.local/src && git clone https://github.com/yahngming/dwm && cd dwm && sudo make clean install
	cd ~/.local/src && git clone https://github.com/yahngming/dmenu && cd dmenu && sudo make clean install
	cd ~/.local/src && git clone https://github.com/yahngming/st && cd st && sudo make clean install
	yay -S --noconfirm bibata-cursor-git chicago95-theme dragon-drop newsraft python-pywalfox wlrctl #base
	yay -S --noconfirm asciiquarium-transparent-git lavat-git neo-matrix ttfx ttysvr # screensaver
	sudo cp -r ~/.config/keyd/ /etc/
	sudo cp -r ~/.config/systemd/ /etc/
	cp ~/.config/fastfetch/config-ibm.jsonc ~/.config/fastfetch/config.jsonc
	cp ~/.config/waybar/config-chicago.jsonc ~/.config/waybar/config.jsonc
	cp ~/.config/waybar/style-chicago.css ~/.config/waybar/style.css
	echo "start-umbriel" > ~/.config/desktop
	echo "ttesvr" > ~/.config/screensaver
	echo "light" > ~/.config/theme
	pywalfox install
	reboot
}

chromeos() {
	sudo apt install git
	mkdir -p ~/.local/src
	cd ~/.local/src && git clone https://github.com/yahngming/dot && cd dot && bash .local/bin/dot
	sudo dpkg --add-architecture i386
	sudo mkdir -pm755 /etc/apt/keyrings
	wget -qO- https://raw.githubusercontent.com/eza-community/eza/main/deb.asc | sudo gpg --dearmor -o /etc/apt/keyrings/gierens.gpg
	echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/gierens.gpg] http://deb.gierens.de stable main" | sudo tee /etc/apt/sources.list.d/gierens.list
	sudo chmod 644 /etc/apt/keyrings/gierens.gpg /etc/apt/sources.list.d/gierens.list
	sudo wget -O /etc/apt/keyrings/winehq-archive.key https://dl.winehq.org/wine-builds/winehq.key
	sudo wget -NP /etc/apt/sources.list.d/ https://dl.winehq.org/wine-builds/debian/dists/bookworm/winehq-bookworm.sources
	sudo apt update
	sudo apt install bat eza fastfetch fd-find lolcat vim
	sudo apt install --install-recommends winehq-stable
	git clone --depth 1 https://github.com/junegunn/fzf.git ~/.local/src/fzf && ~/.local/src/fzf/install
	curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh
	ln -s /usr/bin/batcat ~/.local/bin/bat
	ln -s $(which fdfind) ~/.local/bin/fd
	ln -s ~/.local/src/fzf/bin/* ~/.local/bin
}

case "$@" in
	arch|chromeos ) $@ ;;
	*             ) echo "Usage: postinstall [arch|chromeos|help]" ;;
esac
