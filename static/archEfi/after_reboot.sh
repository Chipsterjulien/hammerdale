# Vérification qu'on est bien root pour effectuer les actions
if [[ $EUID -ne 0 ]]; then
  echo "Ce script doit être lancé en tant que root"
  exit 1
fi

username="eleve"

echo "Mise en place du réseau"
systemctl enable NetworkManager
systemctl start NetworkManager

echo "Mise en place de l'impression"
systemctl enable cups
systemctl start cups

echo "Mise en place de gdm"
systemctl enable gdm

echo "Mise en place de sshd"
systemctl enable sshd
systemctl start sshd

# sleep 4

# echo "Installation de onlyoffice"
# runuser ${username} -c "yaourt -G onlyoffice-bin"
# cd onlyoffice-bin
# runuser ${username} -c "makepkg --noconfirm"
# pacman -U --noconfirm *.zst
# cd ..
# rm -rf onlyoffice-bin

# echo "Installation de qelectrotech"
# runuser ${username} -c "yaourt -G qelectrotech"
# cd qelectrotech
# runuser ${username} -c "makepkg --noconfirm"
# pacman -U --noconfirm *.zst
# cd ..
# rm -rf qelectrotech
