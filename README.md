# vol2power

Use **Volume Up as the power button** on an Android phone with a broken power key. No root and no APK needed.

Tested on Oppo A15s (CPH2179), Android 10 / ColorOS 7.2.

## How it works

A tiny shell daemon runs on the phone as the `adb shell` user:

```sh
getevent -l | while read -r dev type code value; do
  [ "$code" = KEY_VOLUMEUP ] && [ "$value" = DOWN ] && input keyevent KEYCODE_POWER
done
```

- `getevent` reads raw key events. The shell user is in the `input` group, so this works without root, even with the screen off.
- `input keyevent KEYCODE_POWER` sends a power key press: screen off turns on, screen on turns off.
- The daemon is detached with `setsid nohup`, so it keeps running after the USB cable is unplugged.

## Usage

Requirements: `adb` on your PC and USB debugging enabled on the phone.

```sh
./start.sh   # push and start the daemon
./stop.sh    # stop it
```

Run `./start.sh` again after every reboot. Without root, nothing can autostart as the shell user.

## Limitations

- About 1 second of delay per press, because Android's `input` command starts slowly.
- With the screen on, Volume Up also raises the volume one step before the screen turns off. Without root the original event cannot be blocked.
- Volume Up on a wired headset also toggles the screen.
- **Do not shut the phone down.** Software cannot power it back on. Use reboot instead, then run `./start.sh`.

## Why not remap the key?

Changing `/system/usr/keylayout/*.kl` needs root. Writing a `KEY_POWER` event straight to `/dev/input/event*` is blocked by SELinux for the shell user.
