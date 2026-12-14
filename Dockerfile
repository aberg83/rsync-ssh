FROM alpine:3
LABEL org.opencontainers.image.source="https://github.com/aberg83/rsync-ssh"
RUN apk add --no-cache openssh-server rsync \
 && mkdir -p /var/empty /hostkeys /data \
 && adduser -D -u 99 -G users -s /bin/sh -h /home/mne mne \
 && printf '%s\n' \
    'use chroot = no' \
    'read only = no' \
    'list = yes' \
    '' \
    '[mne]' \
    '    path = /data' \
    '    comment = MNE backups' \
    > /etc/rsyncd.conf \
 && cp /etc/rsyncd.conf /home/mne/rsyncd.conf \
 && chown mne /home/mne/rsyncd.conf \
 && printf '%s\n' \
    'Port 22' \
    'HostKey /hostkeys/ssh_host_ed25519_key' \
    'HostKey /hostkeys/ssh_host_rsa_key' \
    'PermitRootLogin no' \
    'AllowUsers mne' \
    'PasswordAuthentication yes' \
    'KbdInteractiveAuthentication no' \
    'AllowTcpForwarding no' \
    'X11Forwarding no' \
    'AllowAgentForwarding no' \
    'PermitTunnel no' \
    > /etc/ssh/sshd_config
COPY entrypoint.sh /entrypoint.sh
RUN chmod 0755 /entrypoint.sh
EXPOSE 22
ENTRYPOINT ["/entrypoint.sh"]
