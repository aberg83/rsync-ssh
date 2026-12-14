# rsync-ssh

Small Alpine image with OpenSSH and rsync, used as an rsync-over-SSH backup target.
Published to `ghcr.io/aberg83/rsync-ssh`.

The login user is `mne` (uid 99, gid 100). Mount a password file at `/run/pw/password`,
host keys at `/hostkeys` and the backup folder at `/data`. Port 22 inside the container.
