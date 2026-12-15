# .bash_profile

# Get the aliases and functions
[ -f $HOME/.bashrc ] && . $HOME/.bashrc



# Ensure user runtime directory exists
if [ -z "$XDG_RUNTIME_DIR" ]; then
    export XDG_RUNTIME_DIR="/run/user/$(id -u)"
fi

# Ensure D-Bus session bus is assigned
if [ -z "$DBUS_SESSION_BUS_ADDRESS" ] && [ -S "$XDG_RUNTIME_DIR/bus" ]; then
    export DBUS_SESSION_BUS_ADDRESS="unix:path=$XDG_RUNTIME_DIR/bus"
fi

# Fallback launch for PipeWire if the environment misses it
if [ -n "$DBUS_SESSION_BUS_ADDRESS" ] && ! pgrep -x pipewire > /dev/null; then
    pipewire &
    pipewire-pulse &
    wireplumber &
fi
