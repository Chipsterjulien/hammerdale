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
# Création d'une nouvelle table de partitions de type msdos
parted /dev/sda --script mklabel msdos

# Création de la première partition primaire de 400 Mo et la marquer comme bootable
parted /dev/sda --script mkpart primary ext4 1MiB 401MiB
parted /dev/sda --script set 1 boot on

# Création de la deuxième partition primaire qui occupe tout l'espace restant
parted /dev/sda --script mkpart primary ext4 401MiB 100%

echo "Formattage des partitions"
mkfs.ext4 -F ${part}1
mkfs.ext4 -F ${part}2

echo "Montage des partitions"
mount ${part}2 /mnt
mkdir /mnt/boot
mount ${part}1 /mnt/boot

echo "Installation des programmes nécessaires"
pacstrap /mnt base base-devel linux linux-firmware vim grub net-tools bash-completion git wget curl yajl htop networkmanager ntfs-3g dosfstools

echo "Création du fichier /mnt/etc/fstab"
genfstab -U /mnt >> /mnt/etc/fstab

curl https://julien.hammerdale.ovh/archWithoutImg/install_chroot.sh -o /mnt/install_chroot.sh
chmod +x /mnt/install_chroot.sh

echo "Chroot"
arch-chroot /mnt ./install_chroot.sh -p ${part} -n ${name}
rm /mnt/install_chroot.sh

echo "Démontage des partitions"
sync
umount /mnt/boot
umount -R /mnt