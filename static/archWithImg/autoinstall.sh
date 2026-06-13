# part="/dev/sda"

helpFunction() {
  echo ""
  echo "Usage: curl -s https://julien.hammerdale.ovh/autoinstall.sh | $0 -s -- -p /dev/sdX -n pc_casier"
  echo "Usage: $0 -s -- -p /dev/sdX -n pc_casier"
  echo "Usage: $0 -p /dev/sdX -n pc_casier"
  echo -e "\t-p l'emplacement du disque dur (ex.: /dev/sda)"
  echo -e "\t-n l'hosts de la machine"
  exit 1
}

# Vérification qu'on est bien root pour effectuer les actions
if [[ $EUID -ne 0 ]]; then
  echo "Ce script doit être lancé en tant que root"
  exit 1
fi

while getopts "p:n:" opt
do
  case "$opt" in
    p ) part="$OPTARG" ;;
    n ) name="$OPTARG" ;;
    ? ) helpFunction ;; # Print helpFunction in case parameter is non-existent
  esac
done

# Print helpFunction in case parameters are empty
if [ -z "$part" ]
then
  echo "Aucun paramètre pour -p";
  helpFunction
fi

if [ -z "$name" ]
then
  echo "Aucun paramètre pour -n";
  helpFunction
fi

echo "Partitionnement du disque dur"
echo -e "o\nn\np\n1\n\n+400M\nt\nc\nn\np\n2\n\n\nw" | fdisk ${part}

echo "Formattage des partitions"
mkfs.ext4 -F ${part}1
mkfs.ext4 -F ${part}2

echo "Montage des partitions"
mount ${part}2 /mnt
mkdir /mnt/boot
mount ${part}1 /mnt/boot

echo "Installation des programmes nécessaires"
pacstrap /mnt base base-devel linux linux-firmware gvim xfce4 xfce4-goodies firefox firefox-i18n-fr love code gimp jre-openjdk libreoffice-still libreoffice-still-fr net-tools bash-completion python lua git evince cups htop wget yajl curl networkmanager xorg-apps ntfs-3g dosfstools syslinux vlc mpv nautilus gst-plugins-ugly ttf-dejavu ttf-liberation ttf-carlito foomatic-db-engine kwidgetsaddons kcoreaddons gdm inkscape

echo "Création du fichier /mnt/etc/fstab"
genfstab -U /mnt >> /mnt/etc/fstab

curl https://julien.hammerdale.ovh/archWithImg/install_chroot.sh -o /mnt/install_chroot.sh
chmod +x /mnt/install_chroot.sh

echo "Chroot"
arch-chroot /mnt ./install_chroot.sh -n ${name}
rm /mnt/install_chroot.sh

echo "Démontage des partitions"
sync
# umount /mnt/boot
umount -R /mnt