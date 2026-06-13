#!/usr/bin/env bash
###############################################################################
# INSTALL.SH – Durcissement Ubuntu/Debian + Docker/Nginx + AIDE/rkhunter + auditd
# Sécurité : UFW, Fail2ban, SSH durci, Unattended-Upgrades, journald persistant,
#            auditd (low-noise + SMS filtrés), AIDE (baseline propre), rkhunter.
# Timers hebdo (samedi) : AIDE 09:05, rkhunter 09:20, SMS seulement côté systemd.
# Dernière mise à jour : 2025-08-28
###############################################################################
set -euo pipefail
IFS=$'\n\t'
umask 077

[[ $EUID -eq 0 ]] || { echo "❌ Exécute ce script en root." >&2; exit 1; }

# --- CONFIGURATION SAUVEGARDE ---
# Adaptez ces variables pour les scripts push-aidedb et push-rkhdb
BACKUP_HOST_IP="192.168.1.40"
BACKUP_REMOTE_USER="pi"
AIDE_BACKUP_DIR="/home/pi/aide_db"
RKH_BACKUP_DIR="/home/pi/rkhunter_db"

# Secrets SMS (idempotent)
if [[ ! -f /root/.smsapi ]]; then
  cat >/root/.smsapi <<'EOF'
SMS_USER=95464384
SMS_PASS=bA6ABQBfzntMHX
EOF
  chmod 600 /root/.smsapi
fi
source /root/.smsapi

# Détermination robuste de l'utilisateur non-root
SSH_USER="${SUDO_USER:-}"
if [[ -z "${SSH_USER}" ]] || ! id "${SSH_USER}" &>/dev/null; then
  SSH_USER="$(awk -F: '$3==1000{print $1; exit}' /etc/passwd || true)"
fi
: "${SSH_USER:?Impossible de déterminer un utilisateur non-root pour SSH}"

export DEBIAN_FRONTEND=noninteractive
step() { echo -e "\e[32m[$1] $2\e[0m"; }

install_sms_wrapper() {
  step 1 "Wrapper SMS"
  cat >/usr/local/bin/send_sms_wrapper.sh <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
source /root/.smsapi
/usr/bin/http --ignore-stdin \
  "https://smsapi.free-mobile.fr/sendmsg?user=$SMS_USER&pass=$SMS_PASS" \
  "msg=${1:-(vide)}" &>/dev/null || true
EOF
  chmod +x /usr/local/bin/send_sms_wrapper.sh
}

install_ssh_key() {
  step 2 "Installation clé SSH"
  PUB_KEY='ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCd2HHCQCiyde+5CHCJGcRNmNj1doHOF3v4iJzADeLHQQ2hmH+xPVktpL1F6QB5JUNJ2bjGWBFwt+XFVybQYmFNbIJwOg6/tHNB5SHof6i0R+UeTkRGoWLBvr9+KGFfTa5oCaUl7//4nIRFMUmsYNdw5jRxWwqay44TGrAtgXDzcca05Dst03KD39ssj40aujqBtoZ/fyi0k+CWiqzcVW8GNJDTSV4pesaaHyDOhcDHwS/X36zUprc0M85IIQwR2R7I5pzoOlSuDMfpcdfx8FLA4KYRq0H9PRKyap6mISWmrGrkI9WUDXAnPOF/MS/CrHb0bc1AQzzpejss9bUTXFtHhFTjISFYSSbAo8ZEXKe4eSLF7bqFhgeIULC3NhfQkK9wAHhkbiFuK6xJQWBiV4F0+dsYkJ7pnDYjA7s87Wf5eJeULPpMCZWoG2iv4uwtQhd//yzGnGSv12U8Ax8bIHE1PpaRPlubfc3N0C8gB9b9ljZ0ZeOvcg4LccVY7TK2HdQe9lECorF+weV2g9UxgOIgmJChKWGMkrw0h8hd/gf+3r6KUdpITLrGyanHG5knddOjSa1MOwibsAgSQfHL+w/rDjVjiKQkwrOU0X8b/tgYKWwdjPhGaw5dponUFRwWCtdQj6fIgBuGs5UaqGUwNsy+4/AudJxj5kT4TW0FSrFLOQ== julien@julien-Portable'
  SSH_DIR="/home/$SSH_USER/.ssh"
  AUTH_KEYS="$SSH_DIR/authorized_keys"
  mkdir -p "$SSH_DIR" && chmod 700 "$SSH_DIR" && chown "$SSH_USER:$SSH_USER" "$SSH_DIR"
  grep -Fq -- "$PUB_KEY" "$AUTH_KEYS" 2>/dev/null || echo "$PUB_KEY" >>"$AUTH_KEYS"
  chmod 600 "$AUTH_KEYS" && chown "$SSH_USER:$SSH_USER" "$AUTH_KEYS"
}

install_base_packages() {
  step 3 "MàJ système + repo Docker officiel"
  apt-get update
  apt-get install -y ca-certificates curl gnupg lsb-release httpie

  # Repo Docker (Ubuntu/Debian) avec keyring lisible par _apt
  install -m 0755 -d /etc/apt/keyrings
  if command -v lsb_release >/dev/null 2>&1 && [[ "$(lsb_release -is)" == "Ubuntu" ]]; then
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
      gpg --dearmor -o /etc/apt/keyrings/docker.gpg
    chmod a+r /etc/apt/keyrings/docker.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" \
      | tee /etc/apt/sources.list.d/docker.list >/dev/null
  elif [[ -e /etc/debian_version ]]; then
    . /etc/os-release
    curl -fsSL https://download.docker.com/linux/debian/gpg | \
      gpg --dearmor -o /etc/apt/keyrings/docker.gpg
    chmod a+r /etc/apt/keyrings/docker.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/debian ${VERSION_CODENAME} stable" \
      | tee /etc/apt/sources.list.d/docker.list >/dev/null
  fi

  apt-get update
  apt-get dist-upgrade -y
  apt-get install -y \
    docker-ce docker-ce-cli containerd.io \
    docker-buildx-plugin docker-compose-plugin \
    nginx ufw fail2ban openssh-server \
    syncthing vim htop ncdu tree \
    logrotate unattended-upgrades \
    python3-venv python3-pip bash-completion

  if ! apt-get install -y locate; then
    apt-get install -y plocate
  fi
}

fix_executable_perms() {
  # Exécutables utilisables par l’utilisateur
  chown root:root /usr/local/bin/aide-check /usr/local/bin/aide-propupd \
                   /usr/local/bin/rkh-check /usr/local/bin/motd-now \
                   /usr/local/bin/push-aidedb /usr/local/bin/push-rkhdb 2>/dev/null || true
  chmod 755       /usr/local/bin/aide-check /usr/local/bin/aide-propupd \
                   /usr/local/bin/rkh-check /usr/local/bin/motd-now \
                   /usr/local/bin/push-aidedb /usr/local/bin/push-rkhdb 2>/dev/null || true

  # Scripts root-only (PAM, auditd, SMS)
  chown root:root /usr/local/bin/ssh_pam_alert.sh /usr/local/bin/sudo_pam_alert.sh \
                   /usr/local/sbin/auditd-sms-filter.sh /usr/local/bin/send_sms_wrapper.sh 2>/dev/null || true
  chmod 700       /usr/local/bin/ssh_pam_alert.sh /usr/local/bin/sudo_pam_alert.sh \
                   /usr/local/sbin/auditd-sms-filter.sh /usr/local/bin/send_sms_wrapper.sh 2>/dev/null || true

  # Log rkhunter lisible par 'adm'
  touch /var/log/rkhunter-update.log
  chown root:adm /var/log/rkhunter-update.log
  chmod 640      /var/log/rkhunter-update.log
}


remove_postfix_if_present() {
  step 4 "Suppression Postfix (purge + cleanup renforcé)"
  systemctl stop postfix postfix.socket 2>/dev/null || true
  systemctl disable postfix postfix.socket 2>/dev/null || true
  systemctl mask postfix 2>/dev/null || true
  apt-get remove -y postfix || true
  apt-get purge -y 'postfix*' 'exim4*' 'sendmail*' 'nullmailer*' 'ssmtp*' 'msmtp*' 'opensmtpd*' || true
  apt-get autoremove -y --purge || true
  pkill -x master 2>/dev/null || true
  id postfix &>/dev/null && userdel -r postfix || true
  getent group postdrop >/dev/null && groupdel postdrop || true
  getent group postfix  >/dev/null && groupdel postfix  || true
  rm -rf /etc/postfix /var/spool/postfix /var/lib/postfix /var/log/mail* 2>/dev/null || true
}

configure_unattended_upgrades() {
  step 5 "Unattended-Upgrades"
  cat >/etc/apt/apt.conf.d/20auto-upgrades <<'EOF'
APT::Periodic::Update-Package-Lists "1";
APT::Periodic::Download-Upgradeable-Packages "1";
APT::Periodic::Unattended-Upgrade "1";
EOF
  systemctl enable --now unattended-upgrades
}

configure_docker() {
  step 6 "Docker"
  systemctl enable --now docker
  usermod -aG docker "$SSH_USER"
}

configure_sysctl_hardening() {
  step 7 "Durcissement sysctl (réseau)"
  cat >/etc/sysctl.d/99-hardening.conf <<'EOF'
net.ipv4.conf.all.accept_source_route = 0
net.ipv4.conf.all.accept_redirects = 0
net.ipv4.conf.all.send_redirects = 0
net.ipv4.conf.all.rp_filter = 2
net.ipv4.conf.default.rp_filter = 2
net.ipv4.tcp_syncookies = 1
net.ipv4.icmp_echo_ignore_broadcasts = 1
net.ipv6.conf.all.accept_redirects = 0
net.ipv6.conf.default.accept_redirects = 0
EOF
  sysctl -p /etc/sysctl.d/99-hardening.conf
}

configure_journald() {
  step "7bis" "Journald persistant + limites"
  mkdir -p /etc/systemd/journald.conf.d
  cat >/etc/systemd/journald.conf.d/hardening.conf <<'EOF'
[Journal]
Storage=persistent
SystemMaxUse=1G
RateLimitIntervalSec=30s
RateLimitBurst=5000
EOF
  systemctl restart systemd-journald
}

configure_module_blacklist() {
  step 8 "Blacklist modules inutiles"
  cat >/etc/modprobe.d/blacklist_unused.conf <<'EOF'
install cramfs /bin/true
install freevxfs /bin/true
install jffs2 /bin/true
install hfs /bin/true
install hfsplus /bin/true
install squashfs /bin/true
install udf /bin/true
install usb-storage /bin/true
EOF
}

configure_ufw() {
  step 9 "Pare-feu UFW"
  ufw --force reset
  ufw default deny incoming
  ufw default allow outgoing
  ufw limit 22/tcp  comment 'SSH limité'
  ufw allow 80/tcp  comment 'HTTP'
  ufw allow 443/tcp comment 'HTTPS'
  ufw logging on
  ufw --force enable
}

configure_sudo() {
  cat >/etc/sudoers.d/integrity-tools <<'EOF'
# Autoriser ces commandes sans mot de passe pour le groupe "adm"
%adm ALL=(root) NOPASSWD: /usr/local/bin/aide-check, /usr/local/bin/rkh-check
EOF

  chmod 440 /etc/sudoers.d/integrity-tools
  visudo -cf /etc/sudoers.d/integrity-tools >/dev/null || {
    echo "❌ Erreur de syntaxe sudoers"; rm -f /etc/sudoers.d/integrity-tools; return 1;
  }

  usermod -aG adm "$SSH_USER"
}


configure_fail2ban() {
  step 10 "Fail2ban"
  cat >/etc/fail2ban/jail.d/sshd.local <<'EOF'
[sshd]
enabled  = true
backend  = systemd
port     = 22
findtime = 10m
maxretry = 5
bantime  = 1h
EOF

  cat >/etc/fail2ban/filter.d/nginx-dos.conf <<'EOF'
[Definition]
failregex = ^<HOST> - - \[[^\]]+\] "\S+ [^"]+" (?:4\d{2}|5\d{2}|444) \d+ "[^"]*" "[^"]*"
EOF

  cat >/etc/fail2ban/jail.d/nginx-dos.local <<'EOF'
[nginx-dos]
enabled  = true
filter   = nginx-dos
backend  = auto
port     = http,https
logpath  = /var/log/nginx/access.log
findtime = 300
maxretry = 200
bantime  = 15m
EOF
  systemctl enable --now fail2ban
}

harden_sshd() {
  step 11 "Durcissement SSH"
  mkdir -p /etc/ssh/sshd_config.d
  cat >/etc/ssh/sshd_config.d/10-hardening.conf <<EOF
PasswordAuthentication no
PermitRootLogin       no
Protocol              2
AllowUsers            $SSH_USER
KexAlgorithms         curve25519-sha256@libssh.org,diffie-hellman-group18-sha512
Ciphers               chacha20-poly1305@openssh.com,aes256-gcm@openssh.com
MACs                  umac-128-etm@openssh.com,hmac-sha2-512-etm@openssh.com
HostKeyAlgorithms     ssh-ed25519,rsa-sha2-512
UseDNS                no
X11Forwarding         no
MaxAuthTries          4
ClientAliveInterval   300
ClientAliveCountMax   2
EOF
  sed -i 's/^#*PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config
  [ -f /etc/ssh/sshd_config.d/50-cloud-init.conf ] && \
    sed -i 's/^\s*PasswordAuthentication\s\+yes/#&/' /etc/ssh/sshd_config.d/50-cloud-init.conf
  if systemctl list-unit-files | grep -q '^ssh\.socket'; then
    systemctl enable --now ssh.socket
  else
    systemctl enable --now ssh
  fi
  systemctl restart ssh || true
}

install_auditd() {
  step 12 "Installation auditd"
  # Ajout du fallback || pour la compatibilité
  apt-get install -y auditd audispd-plugins || apt-get install -y auditd
  systemctl enable --now auditd
}

configure_auditd() {
  step "12bis" "Configuration auditd (règles & SMS filtrés)"
  install -d -m 0750 /etc/audit/rules.d
  
  # Assurer la compatibilité du répertoire des plugins
  if [[ -d /etc/audisp/plugins.d ]]; then
    PLUGDIR="/etc/audisp/plugins.d"
  else
    PLUGDIR="/etc/audit/plugins.d"
  fi
  install -d -m 0755 "$PLUGDIR"

  cat >/etc/audit/rules.d/10-hardening.rules <<EOF
## Watches
-w /etc/passwd         -p wa -k etc-shadow
-w /etc/shadow         -p wa -k etc-shadow
-w /etc/group          -p wa -k etc-shadow
-w /etc/gshadow        -p wa -k etc-shadow
-w /etc/sudoers        -p wa -k sudoers
-w /etc/sudoers.d/     -p wa -k sudoers
-w /etc/ssh/sshd_config        -p wa -k sshd
-w /etc/ssh/sshd_config.d/     -p wa -k sshd
-w /home/$SSH_USER/.ssh/authorized_keys -p wa -k ssh-authkeys
-w /etc/apt/sources.list       -p wa -k apt-sources
-w /etc/apt/sources.list.d/    -p wa -k apt-sources
-w /etc/systemd/system/        -p wa -k systemd-units
## Modules noyau
-a always,exit -F arch=b64 -S init_module,finit_module,delete_module -k kmod
-a always,exit -F arch=b32 -S init_module,delete_module -k kmod
## (Option) hébergements
-w /usr/local/bin       -p wa -k local-bin
-w /etc/cron.d          -p wa -k cron
-w /etc/cron.daily      -p wa -k cron
-w /etc/cron.weekly     -p wa -k cron
-w /etc/apparmor.d      -p wa -k apparmor
## Verrouillage des règles
-e 2
EOF
  chmod 640 /etc/audit/rules.d/10-hardening.rules

  if command -v augenrules >/dev/null 2>&1; then
    augenrules --load
  else
    auditctl -R /etc/audit/rules.d/10-hardening.rules || true
  fi

  cat >/usr/local/sbin/auditd-sms-filter.sh <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
READ_ALL="$(cat - | tr -d '\0' || true)"
if grep -qE ' key=(etc-shadow|sudoers|sshd|ssh-authkeys|systemd-units|kmod|apt-sources|local-bin|cron|apparmor)\b' <<<"$READ_ALL"; then
  KEY="$(sed -n 's/.* key=\([^[:space:]]\+\).*/\1/p' <<<"$READ_ALL" | head -1)"
  /usr/local/bin/send_sms_wrapper.sh "AUDIT ⚠️ $(hostname) key=${KEY:-unknown}" || true
fi
exit 0
EOF
  chmod 700 /usr/local/sbin/auditd-sms-filter.sh

  cat >"$PLUGDIR/99-sms-exec.conf" <<'EOF'
active = yes
direction = out
path = /usr/local/sbin/auditd-sms-filter.sh
type = always
args =
format = string
EOF
  chmod 640 "$PLUGDIR/99-sms-exec.conf"

  systemctl restart auditd
}

install_aide() {
  step 13 "Installation AIDE"
  apt-get install -y aide
}

configure_aide() {
  step "13bis" "Configuration AIDE (database_in/out + includes + exclusions)"
  mkdir -p /etc/aide/aide.conf.d

  # 1) Drop-ins d'abord (pour que les @@include pointent vers des fichiers existants)
  cat >/etc/aide/aide.conf.d/00_root_dironly.conf <<'EOF'
DIRONLY = p+u+g+acl+xattrs
/root DIRONLY
!/root/.bash_history
EOF

  cat >/etc/aide/aide.conf.d/10_noise_excludes.conf <<'EOF'
# --- Fichiers système et virtuels ---
!/dev
!/tmp
!/run
!/proc
!/sys
!/boot/grub

# --- Caches et logs ---
!/var/log
!/var/cache

# --- Exclusions pour les services et paquets ---
!/var/lib/containerd
!/var/lib/docker
!/var/lib/snapd
!/var/lib/fwupd
!/var/lib/upower
!/var/lib/PackageKit
!/var/lib/ubuntu-advantage
!/var/lib/update-notifier
!/var/spool/postfix

# --- Fichiers d'état des outils d'intégrité (NE PAS MODIFIER) ---
!/var/lib/rkhunter/db/rkhunter.dat
!/var/lib/rkhunter/db/rkhunter.dat.old
!/var/lib/rkhunter/db/rkhunter_prop_list.dat
!/var/lib/rkhunter/db/mirrors.dat
!/var/lib/rkhunter/tmp
!/var/lib/aide/aide.db.new

# --- Fichiers d'état système et utilisateur ---
!/run/systemd
!/var/lib/systemd/timers
!/home/*/.lesshst
!/root/.lesshst
!/home/*/.bash_history
!/root/.bash_history
!/var/lib/landscape/landscape-sysinfo.cache
EOF

  # 2) Sauvegarde & nettoyage
  cp -a /etc/aide/aide.conf /etc/aide/aide.conf.bak.$(date +%F_%H%M%S) || true
  sed -i -E '/^\s*database\s*=.*/d' /etc/aide/aide.conf
  sed -i -E '/^\s*database_in\s*=.*/d' /etc/aide/aide.conf
  sed -i -E '/^\s*database_out\s*=.*/d' /etc/aide/aide.conf
  sed -i -E '/^@@include.*aide\.conf\.d/d' /etc/aide/aide.conf
  sed -i -E '/^\s*gzip_dbout\s*=.*/d' /etc/aide/aide.conf

  # 3) Réécriture avec includes explicites (pas de wildcard)
  {
    echo "# Configuration AIDE générée par script d'installation"
    echo "@@include /etc/aide/aide.conf.d/00_root_dironly.conf"
    echo "@@include /etc/aide/aide.conf.d/10_noise_excludes.conf"
    echo "database_in=file:/var/lib/aide/aide.db"
    echo "database_out=file:/var/lib/aide/aide.db.new"
    echo "gzip_dbout=no"
    echo
    # Conserver le reste du fichier existant (sans doublons des lignes ci-dessus)
    grep -vE '^(database|database_in|database_out|gzip_dbout|@@include.*aide\.conf\.d)' /etc/aide/aide.conf.bak.* 2>/dev/null || true
  } > /etc/aide/aide.conf.tmp && mv /etc/aide/aide.conf.tmp /etc/aide/aide.conf
}


install_aide_db_backup() {
  step "13ter" "push-aidedb"
  cat >/usr/local/bin/push-aidedb <<EOF
#!/usr/bin/env bash
set -euo pipefail
BACKUP_HOST="${BACKUP_HOST_IP}"
REMOTE_USER="${BACKUP_REMOTE_USER}"
REMOTE_DIR="${AIDE_BACKUP_DIR}"
TS=\$(date +%Y%m%d-%H%M%S)
F="aide-db.\$(hostname)-\$TS.tgz"
TMP="/tmp/\$F"
tar -C /var/lib/aide -czf "\$TMP" aide.db
if ping -c1 -W1 "\$BACKUP_HOST" &>/dev/null; then
  echo "→ Envoi de \$F vers \$REMOTE_USER@\$BACKUP_HOST:\$REMOTE_DIR"
  ssh -o StrictHostKeyChecking=accept-new "\$REMOTE_USER@\$BACKUP_HOST" "mkdir -p '\$REMOTE_DIR' && cat > '\$REMOTE_DIR/\$F'" <"\$TMP" \
    && echo "✅ Sauvegarde AIDE : \$F" || echo "❌ Échec de l'envoi SSH"
else
  echo "❌ Hôte de sauvegarde (\$BACKUP_HOST) inaccessible"
  exit 1
fi
rm -f "\$TMP"
EOF
  chmod +x /usr/local/bin/push-aidedb
}

# setup_aide_helpers_and_baseline() {
#   step "13quater" "Helpers AIDE + baseline"
#   cat >/usr/local/bin/aide-check <<'EOF'
# #!/usr/bin/env bash
# if [[ $EUID -ne 0 ]]; then exec sudo -n "$0" "$@"; fi
# set -euo pipefail
# PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

# CONF="/etc/aide/aide.conf"
# TMP=$(mktemp /tmp/aide.XXXXXX)

# set +e
# /usr/bin/aide --check --config "$CONF" >"$TMP" 2>&1
# rc=$?
# set -e

# if [[ $rc -eq 0 ]]; then
#   echo "✅ AIDE OK (aucun changement)."
#   rm -f "$TMP"
#   exit 0
# elif [[ $rc -eq 5 || $rc -eq 7 ]]; then
#   echo "⚠️  AIDE a détecté des changements (rc=$rc). Rapport : $TMP"
#   exit $rc
# else
#   echo "❌ AIDE erreur rc=$rc. Rapport : $TMP"
#   exit "$rc"
# fi
# EOF
# chmod +x /usr/local/bin/aide-check

#   cat >/usr/local/bin/aide-propupd <<'EOF'
# #!/usr/bin/env bash
# set -euo pipefail
# CONF="/etc/aide/aide.conf"
# if [[ $EUID -ne 0 ]]; then exec sudo -n "$0" "$@"; fi
# echo "🔄 Mise à jour de la baseline AIDE..."
# aide --update --config "$CONF" >/dev/null 2>&1
# if [[ -f /var/lib/aide/aide.db.new ]]; then
#   mv /var/lib/aide/aide.db.new /var/lib/aide/aide.db
#   echo "✅ Baseline AIDE mise à jour."
# else
#   echo "❌ Erreur lors de la mise à jour de la baseline AIDE"
#   exit 1
# fi
# EOF
#   chmod +x /usr/local/bin/aide-propupd

#   echo "🔍 Initialisation baseline AIDE..."
#   TMP=$(mktemp /tmp/aideinit.XXXXXX)
#   set +e
#   aide --init --config /etc/aide/aide.conf >"$TMP" 2>&1
#   rc=$?
#   set -e
#   if [[ $rc -eq 0 && -f /var/lib/aide/aide.db.new ]]; then
#     mv /var/lib/aide/aide.db.new /var/lib/aide/aide.db
#     rm -f "$TMP"
#     echo "✅ Baseline AIDE créée."
#   else
#     echo "⚠️  Baseline AIDE non créée proprement (rc=$rc). Rapport: $TMP"
#   fi
# }

create_aide_helpers() {
  step "13quater-A" "Création des scripts helpers AIDE"
  cat >/usr/local/bin/aide-check <<'EOF'
#!/usr/bin/env bash
if [[ $EUID -ne 0 ]]; then exec sudo -n "$0" "$@"; fi
set -euo pipefail
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

CONF="/etc/aide/aide.conf"
TMP=$(mktemp /tmp/aide.XXXXXX)

set +e
/usr/bin/aide --check --config "$CONF" >"$TMP" 2>&1
rc=$?
set -e

if [[ $rc -eq 0 ]]; then
  echo "✅ AIDE OK (aucun changement)."
  rm -f "$TMP"
  exit 0
elif [[ $rc -eq 5 || $rc -eq 7 ]]; then
  echo "⚠️  AIDE a détecté des changements (rc=$rc). Rapport : $TMP"
  exit $rc
else
  echo "❌ AIDE erreur rc=$rc. Rapport : $TMP"
  exit "$rc"
fi
EOF
# Note : pas besoin de chmod +x ici, fix_executable_perms s'en chargera

  cat >/usr/local/bin/aide-propupd <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
CONF="/etc/aide/aide.conf"
if [[ $EUID -ne 0 ]]; then exec sudo -n "$0" "$@"; fi
echo "🔄 Mise à jour de la baseline AIDE..."
aide --update --config "$CONF" >/dev/null 2>&1
if [[ -f /var/lib/aide/aide.db.new ]]; then
  mv /var/lib/aide/aide.db.new /var/lib/aide/aide.db
  echo "✅ Baseline AIDE mise à jour."
else
  echo "❌ Erreur lors de la mise à jour de la baseline AIDE"
  exit 1
fi
EOF
# Note : pas besoin de chmod +x ici, fix_executable_perms s'en chargera
}

# NOUVELLE FONCTION 2: Initialisation de la baseline AIDE
initialize_aide_baseline() {
  step "13quater-B" "Initialisation baseline AIDE"
  echo "🔍 Initialisation baseline AIDE (après fix des permissions)..."
  TMP=$(mktemp /tmp/aideinit.XXXXXX)
  set +e
  aide --init --config /etc/aide/aide.conf >"$TMP" 2>&1
  rc=$?
  set -e
  if [[ $rc -eq 0 && -f /var/lib/aide/aide.db.new ]]; then
    mv /var/lib/aide/aide.db.new /var/lib/aide/aide.db
    rm -f "$TMP"
    echo "✅ Baseline AIDE créée."
  else
    echo "⚠️  Baseline AIDE non créée proprement (rc=$rc). Rapport: $TMP"
  fi
}

install_rkhunter() {
  step 14 "Installation rkhunter"
  apt-get install -y rkhunter ca-certificates
}

configure_rkhunter_complete() {
  step "14bis" "Configuration rkhunter (complète)"
  cp -a /etc/rkhunter.conf /etc/rkhunter.conf.bak.$(date +%F_%H%M%S) || true
  sed -i -E 's|^#?\s*MIRRORS_MODE=.*|MIRRORS_MODE=0|' /etc/rkhunter.conf
  sed -i -E 's|^#?\s*UPDATE_MIRRORS=.*|UPDATE_MIRRORS=1|' /etc/rkhunter.conf
  sed -i -E 's|^#?\s*WEB_CMD="/bin/false"|WEB_CMD=/usr/bin/curl -L|' /etc/rkhunter.conf

  if ! grep -q "CONFIGURATION AJOUTÉE PAR SCRIPT D'INSTALLATION" /etc/rkhunter.conf; then
    cat >>/etc/rkhunter.conf <<'EOF'

# --- CONFIGURATION AJOUTÉE PAR SCRIPT D'INSTALLATION ---
ALLOWHIDDENFILE=/etc/.resolv.conf.systemd-resolved.bak
ALLOWHIDDENFILE=/etc/.updated
ALLOWHIDDENFILE=/etc/.resolv.conf.dhclient-new
SCRIPTWHITELIST=/usr/bin/lwp-request
ALLOWUSERFILES=/dev/null
EOF
  fi

  # Wrapper rkh-check (avec log de --update)
  # /usr/local/bin/rkh-check
cat >/usr/local/bin/rkh-check <<'EOF'
#!/usr/bin/env bash
if [[ $EUID -ne 0 ]]; then exec sudo -n "$0" "$@"; fi
set -euo pipefail
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

LOG=/var/log/rkhunter-update.log
# Créer le log si absent (lecture groupe adm utile pour l’utilisateur)
[[ -e "$LOG" ]] || install -o root -g adm -m 0640 /dev/null "$LOG"

TMP=$(mktemp /tmp/rkhunter.XXXXXX)
rhk_update_ok=0

{ date; echo "rkhunter --update"; } >>"$LOG"
/usr/bin/rkhunter --update >>"$LOG" 2>&1 && rhk_update_ok=1 || true

echo "Création de la base de rkhunter"

set +e
/usr/bin/timeout 600 /usr/bin/rkhunter --check --sk --rwo >"$TMP" 2>&1
rc=$?
set -e

if grep -q "Warning:" "$TMP"; then
  echo "⚠️  Rkhunter a détecté des avertissements. Rapport: $TMP"
  if [[ "${RKH_SMS:-0}" == "1" ]]; then
    [[ -x /usr/local/bin/send_sms_wrapper.sh ]] && /usr/local/bin/send_sms_wrapper.sh "Rkhunter ⚠️ sur $(hostname). Voir $TMP"
  fi
  exit 1
else
  echo "✅ Rkhunter OK (aucun warning). (update=${rhk_update_ok})"
  rm -f "$TMP"
  exit 0
fi
EOF
chmod +x /usr/local/bin/rkh-check
}

install_rkh_db_backup() {
  step "14ter" "push-rkhdb"
  cat >/usr/local/bin/push-rkhdb <<EOF
#!/usr/bin/env bash
set -euo pipefail
BACKUP_HOST="${BACKUP_HOST_IP}"
REMOTE_USER="${BACKUP_REMOTE_USER}"
REMOTE_DIR="${RKH_BACKUP_DIR}"
TS=\$(date +%Y%m%d-%H%M%S)
F="rkhunter-db.\$(hostname)-\$TS.tgz"
TMP="/tmp/\$F"
tar -C /var/lib/rkhunter --exclude='tmp/*' -czf "\$TMP" db
if ping -c1 -W1 "\$BACKUP_HOST" &>/dev/null; then
  echo "→ Envoi de \$F vers \$REMOTE_USER@\$BACKUP_HOST:\$REMOTE_DIR"
  ssh -o StrictHostKeyChecking=accept-new "\$REMOTE_USER@\$BACKUP_HOST" "mkdir -p '\$REMOTE_DIR' && cat > '\$REMOTE_DIR/\$F'" <"\$TMP" \
    && echo "✅ Sauvegarde rkhunter : \$F" || echo "❌ Échec de l'envoi SSH"
else
  echo "❌ Hôte de sauvegarde (\$BACKUP_HOST) inaccessible"
  exit 1
fi
rm -f "\$TMP"
EOF
  chmod +x /usr/local/bin/push-rkhdb
}

initialise_rkhunter_baseline() {
  step "14quater" "Initialisation baseline rkhunter (si scan clean)"
  rkhunter --update || true
  TMP=$(mktemp /tmp/rkhinit.XXXXXX)
  timeout 600 rkhunter --check --sk --rwo >"$TMP" 2>&1 || true
  if ! grep -q "Warning:" "$TMP"; then
    rkhunter --propupd
    rm -f "$TMP"
    echo "✅ Baseline rkhunter créée."
  else
    echo "⚠️ Avertissements détectés – baseline NON mise à jour."
    echo "   Rapport : $TMP"
  fi
}

configure_integrity_timers() {
  step 15 "Timers systemd (AIDE & rkhunter)"
  cat >/etc/systemd/system/aide-check.service <<'EOF'
[Unit]
Description=AIDE weekly check (SMS on changes)
After=network.target

[Service]
Type=oneshot
ExecStart=/bin/bash -lc '/usr/local/bin/aide-check >/var/log/aide-check.log 2>&1 || rc=$?; if [ "${rc:-0}" = "5" ] || [ "${rc:-0}" = "7" ]; then /usr/local/bin/send_sms_wrapper.sh "AIDE ⚠️ sur $(hostname). Voir /var/log/aide-check.log"; fi; exit 0'
EOF
  cat >/etc/systemd/system/aide-check.timer <<'EOF'
[Unit]
Description=Run AIDE check every Saturday 09:05

[Timer]
OnCalendar=Sat 09:05
Persistent=true
AccuracySec=1min

[Install]
WantedBy=timers.target
EOF

  cat >/etc/systemd/system/rkh-check.service <<'EOF'
[Unit]
Description=Rkhunter weekly check (SMS on warnings)
After=network.target

[Service]
Type=oneshot
Environment=RKH_SMS=1
ExecStart=/usr/local/bin/rkh-check
EOF
  cat >/etc/systemd/system/rkh-check.timer <<'EOF'
[Unit]
Description=Run Rkhunter check every Saturday 09:20

[Timer]
OnCalendar=Sat 09:20
Persistent=true
AccuracySec=1min

[Install]
WantedBy=timers.target
EOF

  systemctl daemon-reload
  systemctl enable --now aide-check.timer
  systemctl enable --now rkh-check.timer
}

configure_pam_alerts() {
  step 16 "Alertes PAM"

  cat >/usr/local/bin/ssh_pam_alert.sh <<'EOF'
#!/bin/bash
set -euo pipefail
if [[ "${PAM_TYPE:-}" == "open_session" ]] && [[ -n "${PAM_RHOST:-}" ]]; then
  /usr/local/bin/send_sms_wrapper.sh "SSH $(hostname) | USER: ${PAM_USER:-unknown} | FROM: $PAM_RHOST" || true
fi
exit 0
EOF

  cat >/usr/local/bin/sudo_pam_alert.sh <<'EOF'
#!/bin/bash
set -euo pipefail
if [[ "${PAM_TYPE:-}" == "open_session" ]] && [[ -n "${PAM_USER:-}" ]]; then
  CMD=$(ps -o cmd= -p ${PPID:-0} 2>/dev/null || echo "unknown")
  SUDO_COMMAND="${SUDO_COMMAND:-$CMD}"
  # bruits connus
  if [[ "$PAM_USER" == "nobody" ]] && [[ "$SUDO_COMMAND" == *"/usr/bin/find / -ignore_readdir_race"* ]]; then exit 0; fi
  if [[ "$SUDO_COMMAND" == *"/usr/sbin/CRON -f -P"* ]]; then exit 0; fi
  if [[ "$CMD" == *updatedb* || "$CMD" == *apt* || "$CMD" == *dpkg* || "$CMD" == *unattended-upgrade* ]]; then exit 0; fi
  if [[ "$SUDO_COMMAND" == *"/usr/bin/mandb"* || "$SUDO_COMMAND" == *"/usr/sbin/logrotate"* || "$SUDO_COMMAND" == *"/usr/lib/apt/apt.systemd.daily"* ]]; then exit 0; fi
  if [[ "$CMD" == "unknown" ]] || [[ -z "$CMD" ]]; then exit 0; fi
  /usr/local/bin/send_sms_wrapper.sh "SUDO $(hostname) | USER: $PAM_USER | CMD: $CMD" || true
fi
exit 0
EOF

  chmod 755 /usr/local/bin/ssh_pam_alert.sh /usr/local/bin/sudo_pam_alert.sh /usr/local/bin/send_sms_wrapper.sh

  cat >/usr/share/pam-configs/ssh_alert <<'EOF'
Name: SSH SMS Alert
Default: yes
Priority: 900
Session-Type: Additional
Session:
        optional pam_exec.so quiet /usr/local/bin/ssh_pam_alert.sh
EOF

  cat >/usr/share/pam-configs/sudo_alert <<'EOF'
Name: Sudo SMS Alert
Default: yes
Priority: 900
Session-Type: Additional
Session:
        optional pam_exec.so quiet /usr/local/bin/sudo_pam_alert.sh
EOF

  pam-auth-update --enable ssh_alert sudo_alert
}

configure_motd_banners() {
  step 17 "MOTD et bannières d'accueil"
  cat >/etc/update-motd.d/95-security-status <<'EOF'
#!/bin/bash
echo -e "\n🛡️  \e[1;32mSÉCURITÉ SYSTÈME\e[0m"
echo "───────────────────────────────────────"
echo -n "🔥 UFW: "; systemctl is-active --quiet ufw && echo -e "\e[32m✓ actif\e[0m" || echo -e "\e[31m✗ inactif\e[0m"
echo -n "🚫 Fail2ban: "; systemctl is-active --quiet fail2ban && echo -e "\e[32m✓ actif\e[0m" || echo -e "\e[31m✗ inactif\e[0m"
echo -n "📝 auditd: "; systemctl is-active --quiet auditd && echo -e "\e[32m✓ actif\e[0m" || echo -e "\e[31m✗ inactif\e[0m"
echo -n "🔒 audit rules: "; auditctl -s 2>/dev/null | grep -q 'enabled 2' && echo -e "\e[32mimmutable\e[0m" || echo -e "\e[33mmutable\e[0m"
echo -n "🐳 Docker: "; systemctl is-active --quiet docker && echo -e "\e[32m✓ actif\e[0m" || echo -e "\e[31m✗ inactif\e[0m"

if [ -f /var/lib/rkhunter/db/rkhunter.dat ]; then
  RKH_DATE=$(stat -c %y /var/lib/rkhunter/db/rkhunter.dat 2>/dev/null | cut -d' ' -f1)
  echo "📊 Rkhunter DB: /var/lib/rkhunter/db/rkhunter.dat (date $RKH_DATE)"
else
  echo -e "📊 Rkhunter DB: \e[31mabsente\e[0m (attendue: /var/lib/rkhunter/db/rkhunter.dat)"
fi

if [ -f /var/lib/aide/aide.db ]; then
  AIDE_DATE=$(stat -c %y /var/lib/aide/aide.db 2>/dev/null | cut -d' ' -f1)
  echo "📊 AIDE DB: /var/lib/aide/aide.db (date $AIDE_DATE)"
else
  echo -e "📊 AIDE DB: \e[31mabsente\e[0m (attendue: /var/lib/aide/aide.db)"
fi

echo -e "\n🔧 \e[1;33mCOMMANDES RAPIDES\e[0m"
echo "───────────────────────────────────────"
echo "• aide-check   → Scan AIDE (pas de SMS si manuel) ; aide-propupd ; push-aidedb"
echo "• rkh-check    → Scan rkhunter (SMS si lancé par timer) ; push-rkhdb"
echo "• sysupgrade   → Mise à jour complète du système"
echo "• help-admin   → Voir les raccourcis utiles"
echo ""
EOF
  chmod +x /etc/update-motd.d/95-security-status

  cat >/usr/local/bin/motd-now <<'EOF'
#!/usr/bin/env bash
run-parts /etc/update-motd.d
EOF
  chmod +x /usr/local/bin/motd-now

  chmod -x /etc/update-motd.d/10-help-text 2>/dev/null || true
  chmod -x /etc/update-motd.d/50-motd-news 2>/dev/null || true
  chmod -x /etc/update-motd.d/80-esm 2>/dev/null || true
  chmod -x /etc/update-motd.d/95-hwe-eol 2>/dev/null || true
}

create_aliases() {
  step 18 "Alias shell"
  cat >/etc/profile.d/admin_shortcuts.sh <<'EOF'
alias ll='ls -alFh'
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias rkh-propupd='sudo rkhunter --propupd'
alias motd-now='/usr/local/bin/motd-now'

help-admin () {
  cat <<'HELP'
🛡️  OUTILS SÉCURITÉ ACTIFS
══════════════════════════
UFW, Fail2ban, SSH durci, Unattended-Upgrades, auditd, AIDE, rkhunter

🔍 AIDE
═══════
aide-check        Lancer un scan (pas de SMS si manuel)
aide-propupd      Mettre à jour la baseline
push-aidedb       Sauvegarder la DB AIDE (/var/lib/aide/aide.db)

🕵️ RKHUNTER
═══════════
rkh-check         Lancer un scan (SMS si lancé par timer)
rkh-propupd       Valider la base après changements légitimes
push-rkhdb        Sauvegarder la base rkhunter (/var/lib/rkhunter/db)

🐳 DOCKER
═════════
dps               Statut des conteneurs (docker ps formaté)
docker compose up -d    Démarrer stack (dans /srv/<service>/)

🔧 SYSTÈME
══════════
sysupgrade        Mise à jour complète du système
ll                ls détaillé (ls -alFh)
motd-now          Ré-afficher le MOTD

📱 Alertes SMS: connexions SSH & usages sudo, auditd (évts critiques)
HELP
}
alias sysupgrade='sudo apt-get update && sudo apt-get dist-upgrade -y && sudo apt-get autoremove -y && sudo apt-get autoclean -y && echo -e "\n🔔 Mise à jour terminée !"'
if [[ $- == *i* ]]; then
  if id -u &>/dev/null && { [[ $(id -u) -eq 0 ]] || id -nG 2>/dev/null | grep -qw docker; }; then
    echo -e "\n🎯 \e[1;36mMODE ADMINISTRATION\e[0m"
    echo "• Système durci actif (UFW, Fail2ban, SSH, Unattended-Upgrades, auditd, AIDE, rkhunter)"
    echo "• Tape 'help-admin' pour voir les raccourcis utiles"
  fi
fi
EOF
}

validate_installation() {
  step 19 "Validation finale"
  echo "🔍 Vérification des services..."
  systemctl is-active --quiet ssh fail2ban ufw docker auditd || echo "⚠️ Certains services inactifs"
  docker compose version >/dev/null 2>&1 && echo "✅ Docker Compose V2 installé" || echo "❌ Docker Compose manquant"
  if dpkg -s postfix >/dev/null 2>&1; then
    echo "⚠️ Postfix toujours installé"
  else
    echo "✅ Postfix purgé"
    ! id -u postfix >/dev/null 2>&1 && echo "✅ User 'postfix' absent" || echo "⚠️ User 'postfix' encore présent"
    ! getent group postdrop >/dev/null && echo "✅ Groupe 'postdrop' absent" || echo "⚠️ Groupe 'postdrop' encore présent"
  fi
  echo "✅ Hooks APT : (aucun hook AIDE/rkhunter)"
  sysctl net.ipv4.conf.all.rp_filter >/dev/null 2>&1 && echo "✅ Durcissement sysctl appliqué" || echo "⚠️ Durcissement sysctl non appliqué"
  [ -x /usr/local/bin/aide-check ] && echo "✅ AIDE utilitaire prêt (aide-check)" || echo "⚠️ aide-check manquant"
  [ -x /usr/local/bin/push-aidedb ] && echo "✅ push-aidedb présent" || echo "⚠️ push-aidedb manquant"
  [ -x /usr/local/bin/rkh-check ] && echo "✅ rkh-check prêt" || echo "⚠️ rkh-check manquant"
  [ -x /usr/local/bin/push-rkhdb ] && echo "✅ push-rkhdb présent" || echo "⚠️ push-rkhdb manquant"
  [ -f "/etc/update-motd.d/95-security-status" ] && echo "✅ MOTD sécurité configuré" || echo "⚠️ MOTD manquant"
  grep -q "^PermitRootLogin no" /etc/ssh/sshd_config 2>/dev/null && echo "✅ SSH: PermitRootLogin no" || echo "⚠️ Configuration SSH incomplète"
}

###############################################################################
# MAIN – ordre pensé pour minimiser le bruit dans AIDE
###############################################################################
install_sms_wrapper
install_ssh_key
install_base_packages
remove_postfix_if_present
configure_unattended_upgrades
configure_docker
configure_sysctl_hardening
configure_journald
configure_module_blacklist
configure_ufw
configure_fail2ban
configure_sudo
harden_sshd

# --- Phase 2: Préparation des outils d'intégrité (Configuration) ---
install_auditd
configure_auditd
install_aide
configure_aide
install_rkhunter
configure_rkhunter_complete

# --- Phase 3: Création de TOUS les scripts personnalisés ---
install_aide_db_backup      # Crée push-aidedb
install_rkh_db_backup       # Crée push-rkhdb
create_aide_helpers         # Crée aide-check, aide-propupd (NOUVELLE FONCTION)
configure_pam_alerts        # Crée ssh_pam_alert.sh, sudo_pam_alert.sh
configure_motd_banners      # Crée /etc/update-motd.d/95-security-status et /usr/local/bin/motd-now
create_aliases              # Crée /etc/profile.d/admin_shortcuts.sh

# --- Phase 4: Finalisation des permissions et des baselines ---
# Correction des permissions pour TOUS les scripts créés ci-dessus (y compris aide-check)
fix_executable_perms

# Baseline rkhunter (ses fichiers de DB sont exclus d'AIDE)
initialise_rkhunter_baseline

# Configuration des timers (AIDE doit scanner ces fichiers unit)
configure_integrity_timers

# Baseline AIDE TOUT A LA FIN, pour capturer l'état final des permissions et des fichiers de conf
initialize_aide_baseline    # Crée la baseline AIDE (NOUVELLE FONCTION)

# --- Phase 5: Validation ---
validate_installation

echo -e "\n✅  Installation terminée."
echo "1  Déploie tes conteneurs :  docker compose up -d  dans /srv/<service>"
echo "2  Certificats HTTPS : certbot --nginx -d blog.example.tld --redirect"
echo ""
echo "🛡️  SÉCURITÉ ACTIVE :"
echo "   • UFW, Fail2ban, SSH durci, journald persistant"
echo "   • auditd low-noise (+ SMS filtrés via audispd, règles immutables e=2)"
echo "   • AIDE (aide-check / aide-propupd / push-aidedb)"
echo "   • rkhunter (rkh-check / rkh-propupd / push-rkhdb)"
echo "   • Timers hebdo : AIDE sam. 09:05 ; RKH sam. 09:20 (SMS auto)"
echo "   • MOTD informatif + motd-now"
echo ""
echo "📌 Note : les fichiers rkhunter sont exclus d'AIDE pour éviter les faux positifs"
