#!/bin/sh

XDG_RUNTIME_DIR="/run/user/$(id -u)"
export XDG_RUNTIME_DIR

userresources=$HOME/.Xresources
usermodmap=$HOME/.Xmodmap
sysresources=/etc/X11/xinit/.Xresources
sysmodmap=/etc/X11/xinit/.Xmodmap

# Merge in defaults and keymaps
[ -f $sysresources ] && /usr/bin/xrdb -merge $sysresources
[ -f $sysmodmap ] && /usr/bin/xmodmap $sysmodmap
[ -f "$userresources" ] && /usr/bin/xrdb -merge "$userresources"
[ -f "$usermodmap" ] && /usr/bin/xmodmap "$usermodmap"

if [ -z "$DBUS_SESSION_BUS_ADDRESS" ] && [ -x /usr/bin/dbus-launch ] ; then
  eval "$(dbus-launch --sh-syntax --exit-with-session)"
fi

eval "$(gnome-keyring-daemon --start --components=pkcs11,secrets)"

dbus-update-activation-environment --all

[ -x /usr/bin/vmware-user ] && /usr/bin/vmware-user
[ -x /usr/bin/spice-vdagent ] && /usr/bin/spice-vdagent

export XMODIFIERS=@im=fcitx5
export GTK_IM_MODULE=fcitx5
export QT_IM_MODULE=fcitx5

cat "$HOME/.config/i3/config.base" > "$HOME/.config/i3/config"
cat "$HOME/.config/i3/config.$(hostname)" >> "$HOME/.config/i3/config"

if grep ubuntu /etc/os-release > /dev/null 2>&1 ; then
  sed -i '/^tiling_drag modifier/d' "$HOME/.config/i3/config"
fi

# in X, use ksshaskpass instead of x11-ssh-askpass
export SSH_ASKPASS=/usr/bin/ksshaskpass

# Start i3
exec ssh-agent /usr/bin/i3
