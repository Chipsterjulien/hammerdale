# Vérification qu'on est bien root pour effectuer les actions
if [[ $EUID -ne 0 ]]; then
  echo "Ce script doit être lancé en tant que root"
  exit 1
fi

username="eleve"

echo "Mise en place du réseau"
systemctl enable NetworkManager
systemctl start NetworkManager

echo "Attendre 20s suite au démarrage du réseau"
sleep 20

echo "Installation des paquets manquants"
yaourt -Sy --noconfirm xfce4 xfce4-goodies firefox firefox-i18n-fr love code gimp jre-openjdk libreoffice-still libreoffice-still-fr python lua evince cups xorg-apps htop vlc mpv nautilus gst-plugins-ugly ttf-dejavu ttf-liberation ttf-carlito foomatic-db-engine kwidgetsaddons kcoreaddons gdm inkscape less xorg-server xorg-apps xorg-xinit xorg-drivers

echo "Mise en place de l'impression"
systemctl enable cups
systemctl start cups

echo "Mise en place de gdm"
systemctl enable gdm

echo "Mise en place de sshd"
systemctl enable sshd
systemctl start sshd

echo "Connexion automatique sous gdm"
sed -i -r "s#\[daemon\]#[daemon]\nAutomaticLoginEnable=true\nAutomaticLogin=${username}\n#" /etc/gdm/custom.conf

echo "Ajout de la session xfce au démarrage"
echo "[User]
Session=xfce
Icon=/home/${username}/.face
SystemAccount=false" > /var/lib/AccountsService/users/${username}

chown root:root /etc/gdm/custom.conf
chmod 644 /etc/gdm/custom.conf
chown root:root /var/lib/AccountsService/users/eleve
chmod 644 /var/lib/AccountsService/users/eleve

echo "Installation de onlyoffice"
runuser ${username} -c "yaourt -G onlyoffice-bin"
cd onlyoffice-bin
runuser ${username} -c "makepkg --noconfirm"
pacman -U --noconfirm *.zst
cd ..
rm -rf onlyoffice-bin

echo "Installation de qelectrotech"
runuser ${username} -c "yaourt -G qelectrotech"
cd qelectrotech
runuser ${username} -c "makepkg --noconfirm"
pacman -U --noconfirm *.zst
cd ..
rm -rf qelectrotech
