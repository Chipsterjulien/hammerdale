#!/bin/bash

# Vérifier que le script est exécuté en tant que root
if [ "$EUID" -ne 0 ]; then
  echo "Ce script doit être exécuté en tant que root."
  exit 1
fi

# Chemins des fichiers
SERVICE_FILE="/etc/systemd/system/shutdown-at-21.service"
TIMER_FILE="/etc/systemd/system/shutdown-at-21.timer"

# Création du fichier service
echo "Création du fichier service..."
cat > "$SERVICE_FILE" <<EOF
[Unit]
Description=Shutdown computer at 21:00
After=network.target

[Service]
Type=oneshot
ExecStart=/sbin/shutdown -h now

[Install]
WantedBy=multi-user.target
EOF

# Création du fichier timer
echo "Création du fichier timer..."
cat > "$TIMER_FILE" <<EOF
[Unit]
Description=Timer to shutdown computer at 21:00

[Timer]
OnCalendar=*-*-* 21:00:00
Persistent=true

[Install]
WantedBy=timers.target
EOF

# Rechargement de systemd pour prendre en compte les nouveaux fichiers
echo "Rechargement de systemd..."
systemctl daemon-reload

# Activation et démarrage du timer
echo "Activation et démarrage du timer..."
systemctl enable shutdown-at-21.timer
systemctl start shutdown-at-21.timer

# Confirmation
echo "Installation terminée. Le service d'arrêt automatique à 21h00 est configuré et activé."
exit 0
