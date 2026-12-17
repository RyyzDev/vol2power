#!/bin/sh
# Push and start the daemon. Run again after every phone reboot.
set -e
cd "$(dirname "$0")"
adb push vol2power.sh /data/local/tmp/vol2power.sh >/dev/null
adb shell 'pkill -fx "sh /data/local/tmp/vol2power.sh"; pkill -x getevent; setsid nohup sh /data/local/tmp/vol2power.sh >/dev/null 2>&1 < /dev/null &'
sleep 1
adb shell 'pgrep -fx "sh /data/local/tmp/vol2power.sh" >/dev/null && echo "vol2power running" || echo "vol2power NOT running"'
