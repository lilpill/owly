# Owly for the GNOME top bar

The tray app uses GNOME notifications, a native file picker and an AppIndicator.
Install [Owly's radio service](../../README.md#install) first and check that
`owly doctor` reports `ready`.
The app uses the same adapter, radio modes and firewall configuration as Owly.

The app requires Python 3.10 or later. On Fedora, install `python3-gobject`,
`gtk3`, `libappindicator-gtk3`, and `gnome-shell-extension-appindicator`.
Enable the [AppIndicator extension](https://extensions.gnome.org/extension/615/appindicator-support/)
to show the icon in the top bar.

Build and install the app from this checkout:

```sh
cargo build --release --locked -p owly-cli
contrib/gnome/install.sh target/release/owly
```

Open **Owly AirDrop** from GNOME's app search, or run `~/.local/bin/owly-tray`.
The installer puts the matching Owly binary under `~/.local/libexec/owly-tray/`
and the launcher under `~/.local/bin/`.

- **Receive for 10 Minutes** makes this computer visible to nearby AirDrop
  senders. Use **Accept** or **Decline** in the notification or in the tray's
  **Incoming Requests** menu. Files are saved to Downloads. **Stop Receiving**
  ends visibility early and lets already accepted uploads finish.
- **Send Files** opens a file picker, followed by a list of nearby devices.
  Unlock the target device and turn on AirDrop if it does not appear.
  The top bar menu shows send progress and has a **Cancel Send** action.
- **Quit Owly** closes the tray. Owly releases the radio when receiving is off,
  the device picker is closed, and all transfers have ended.

If the phone never lists the computer, check the existing
[Owly firewall troubleshooting](../../README.md#known-issues).
