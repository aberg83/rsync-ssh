#!/bin/sh
# Starts sshd for rsync-over-SSH backups. Login user is fixed to "mne".
# The password is read from a file; it is never passed on the command line.
set -eu

PW_FILE="${PASSWORD_FILE:-/run/pw/password}"
if [ ! -r "$PW_FILE" ]; then
    echo "password file $PW_FILE is missing or unreadable" >&2
    exit 1
fi

id mne >/dev/null 2>&1 || adduser -D -u 99 -G users -s /bin/sh -h /home/mne mne
printf 'mne:%s\n' "$(cat "$PW_FILE")" | chpasswd

mkdir -p /data
chown mne /data

# Host keys live in a mounted folder so they survive container re-creation.
for type in ed25519 rsa; do
    key="/hostkeys/ssh_host_${type}_key"
    [ -f "$key" ] || ssh-keygen -q -t "$type" -N '' -f "$key"
done

exec /usr/sbin/sshd -D -e
