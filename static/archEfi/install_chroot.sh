# name=pc-fixe

while getopts "p:n:" opt
do
  case "$opt" in
    p ) part="$OPTARG" ;;
    n ) name="$OPTARG" ;;
    ? ) helpFunction ;; # Print helpFunction in case parameter is non-existent
  esac
done

GRUB_CONFIG="/etc/default/grub"
username="eleve"

echo "Définition de la timezone"
ln -sf /usr/share/zoneinfo/Europe/Paris /etc/localtime

echo "Définition des locales"
echo "fr_FR.UTF-8 UTF-8" >> /etc/locale.gen
locale-gen

echo "Définition de la langue du système"
echo "LANG=fr_FR.UTF-8" > /etc/locale.conf

echo "Définition de la disposition du clavier en console"
echo "KEYMAP=fr-latin9" > /etc/vconsole.conf

echo "Définition de l'host"
echo "${name}" > /etc/hostname
echo "
127.0.0.1       localhost
::1             localhost
127.0.1.1       ${name}.localdomain  ${name}
" >> /etc/hosts

echo "Ajout de broadcom et tg3 dans /etc/mkinitcpio.conf"
sed -i -r 's#MODULES=\(\)#MODULES=(broadcom tg3)#' /etc/mkinitcpio.conf

echo "Compilation des modules du kernel"
mkinitcpio -P

# echo "Modification de /boot/syslinux/syslinux.cfg"
# sed -i -r 's#root=/dev/sda3#root=/dev/sda2#' /boot/syslinux/syslinux.cfg
# sed -i -r 's#TIMEOUT 50#TIMEOUT 10#' /boot/syslinux/syslinux.cfg

# echo "Configuration automatique de syslinux"
# syslinux-install_update -i -a -m

echo "Modification du timeout de grub"
sed -i 's/GRUB_TIMEOUT=5/GRUB_TIMEOUT=0/' $GRUB_CONFIG

echo "Configuration automatique de grub"
# grub-install --target=i386-pc ${part}
grub-install --target=x86_64-efi --efi-directory=/boot --bootloader-id=GRUB
grub-mkconfig -o /boot/grub/grub.cfg

echo "Création de l'utilisateur ${username}"
useradd ${username} -m -G wheel,users -s /bin/bash

echo "Installation de package-query"
git clone https://aur.archlinux.org/package-query.git
chown -R ${username}: package-query
cd package-query
runuser ${username} -c "makepkg --noconfirm"
pacman -U --noconfirm *.zst
cd /
rm -rf package-query

echo "Installation de yaourt"
git clone https://github.com/archlinuxfr/yaourt
sed -i -r 's#package-query-git#package-query#' /yaourt/package/PKGBUILD
chown -R ${username}: yaourt
cd yaourt/package
runuser ${username} -c "makepkg --noconfirm"
pacman -U --noconfirm *.zst
cd /
rm -rf yaourt

curl https://julien.hammerdale.ovh/archEfi/after_reboot.sh -o /home/${username}/after_reboot.sh
chmod +x /home/${username}/after_reboot.sh

echo "Mot de passe pour root"
echo "root:root" | chpasswd

echo "Mot de passe pour ${username}"
echo "${username}:${username}" | chpasswd

echo "Connexion automatique sous gdm"
sed -i -r "s#\[daemon\]#[daemon]\nAutomaticLoginEnable=true\nAutomaticLogin=${username}\n#" /etc/gdm/custom.conf

echo "Ajout de la session xfce au démarrage"
echo "[User]
Session=xfce
Icon=/home/${username}/.face
SystemAccount=false" > /var/lib/AccountsService/users/${username}

# mount /root/tmp.img /tmp
# chown -R ${username}: /tmp
# umount /tmp