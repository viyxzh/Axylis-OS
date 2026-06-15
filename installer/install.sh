#!/bin/bash
set -e # Exit immediately if a command exits with a non-zero status

echo "=========================================="
echo "   Initializing Axylis OS Configuration   "
echo "=========================================="

# 1. Update system and sync pacman databases
sudo pacman -Syu --noconfirm

# 2. Install core Axylis packages (i3, polybar, picom, fastfetch, kitty, feh)
echo "--> Installing core graphical environment..."
sudo pacman -S --noconfirm i3-wm polybar picom kitty feh fastfetch rofi lxappearance git xorg-server xorg-xinit base-devel

# 3. Install an AUR Helper (yay) for custom themes/packages
echo "--> Building AUR helper (yay)..."
cd /tmp
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si --noconfirm
cd ~
# 3.5: install wine
yay -S --noconfirm wine-git
# 4. axylis dotfiles from the offcial GitHub repository
echo "--> Deploying Axylis custom configurations..."
DOTFILES_DIR="$HOME/dotfiles"
git clone https://github.com/viyxzh/Axylis-OS/tree/main/dotfiles "$DOTFILES_DIR"

# 5. Create config directories and symlink your files
mkdir -p ~/.config/i3 ~/.config/polybar ~/.config/picom ~/.config/kitty ~/.config/fastfetch

ln -sf "$DOTFILES_DIR/i3/config" ~/.config/i3/config
ln -sf "$DOTFILES_DIR/polybar/config.ini" ~/.config/polybar/config.ini
ln -sf "$DOTFILES_DIR/polybar/launch.sh" ~/.config/polybar/launch.sh
ln -sf "$DOTFILES_DIR/picom/picom.conf" ~/.config/picom/picom.conf
ln -sf "$DOTFILES_DIR/kitty/kitty.conf" ~/.config/kitty/kitty.conf
ln -sf "$DOTFILES_DIR/fastfetch/config.jsonc" ~/.config/fastfetch/config.jsonc

# 5.5: install basic things
sudo pacman -S --noconfirm firefox
sudo pacman -S --noconfirm libreoffice-fresh
# 6. Customize GRUB Bootloader Theme (Optional Rice)
echo "--> Applying Axylis GRUB theme..."
cd /tmp
git clone https://github.com/vinceliuice/grub2-themes.git
cd grub2-themes
# This installs a gorgeous, minimal dark/white monochrome grub theme
sudo ./install.sh -t tela -s dark
cd ~
# 7. Configure Xinit to launch i3 cleanly on login
echo "exec i3" > ~/.xinitrc

echo "=========================================="
echo "    Axylis OS Installation Complete!     "
echo "=========================================="
