#!/usr/bin/env bash

# Terminate polybar if it`s already running
killall -q polybar

# Wait until the processes have been shut down
while pgrep -u $UID -x polybar >/dev/null; do sleep 1; done

# Launch Polybar and tell it it`s a daemon and should run the example .config and in the background
polybar example &

echo ~Polybar launched! ...~
