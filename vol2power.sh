#!/system/bin/sh
# Runs on the phone as the adb shell user, survives USB unplug.
# Volume Up acts as the power key: screen off -> on, screen on -> off.
getevent -l | while read -r dev type code value; do
  [ "$code" = KEY_VOLUMEUP ] && [ "$value" = DOWN ] && input keyevent KEYCODE_POWER
done
