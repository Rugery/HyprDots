set -e
echo "Instalando paquetes con pacman"
sudo pacman -Syu --needed --noconfirm \
    noto-fonts-cjk \
    noto-fonts-emoji \
    noto-fonts \
    nautilus \
    dconf-editor \
    tlp \
    tlp-rdw \
    swaync \
    wofi \
    cliphist \
    brightnessctl \
    nwg-look \
    udisks2 \
    udiskie 


if ! command -v yay &> /dev/null; then
    echo "yay no encontrado. Instalando..."
    git clone https://aur.archlinux.org/yay.git
    cd yay 
    makepkg -si --noconfirm
    cd ..
    rm -rf yay
else
    echo "yay ya está instalado."
fi


yay -S --noconfirm \
    firefox \
    nvim \
    waybar \
    nautilus-open-any-terminal \
    nautilus-admin-gtk4 \
    pyprland \
    hyprpolkitagent \
    zip \
    unzip \
    ttf-cascadia-code \
    swayosd \
    hyprlock \
    hypridle \
    hyprshot \
    ttf-jetbrains-mono-nerd \
    pamac-aur \
    youtube-music-bin \
    swww-git \
    wlogout \
    python-pywalfox \
    python-pywal16 \
    visual-studio-code-bin \
    dotnet-sdk-8.0 \
    dotnet-runtime-8.0 \
    jdk17-openjdk \
    
    
systemctl --user disable --now dunst.service
systemctl enable NetworkManager
systemctl start NetworkManager
systemctl enable tlp --now

if [ -d "/usr/share/themes" ] && [ ! -e "~/themes" ]; then
    ln -s /usr/share/themes/ ~/
fi

if [ -d "/usr/share/icons" ] && [ ! -e "~/icons" ]; then
    ln -s /usr/share/icons/ ~/
fi


sudo pacman -Rs --noconfirm dunst
sudo pacman -Rs --noconfirm dolphin

echo "Instalar SDDM Themes"
sh -c "$(curl -fsSL https://raw.githubusercontent.com/keyitdev/sddm-astronaut-theme/master/setup.sh)"