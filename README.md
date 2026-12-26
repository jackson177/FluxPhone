<h1 align="center">Flux Phone</h1>
<p align="center">An Android dialer with favorite contacts, call history, a keypad and call statistics.</p>
<p align="center">
  <a href="https://github.com/jackson177/FluxPhone/releases/download/v2.34/FluxPhone.apk"><strong>Download Flux Phone 2.34</strong></a> ·
  <a href="https://github.com/jackson177/FluxPhone/releases/tag/v2.34">Release notes and checksum</a> ·
  <a href="https://github.com/jackson177/FluxPhone/issues">Report an issue</a>
</p>

## New in 2.34

Switching between Recents, Recordings and Contacts keeps the list centered. Favorite cards now have two-tone ringing handset icons with photo-colored frames.

**Menu is a full tab.** Switch to Contacts or Recents without closing a sheet. Return to Menu to pick up where you left off. The three-line icon fills as the selection pill reaches it.

Swipe through your favorites to see each contact’s call button spring into place. Press and hold a card for contact options. Tapping the active card or its handset places a call.

## Screenshots

<p align="center">
  <a href="docs/screenshots/recents.webp"><img src="docs/screenshots/recents.webp" width="31%" alt="Recent calls and favorite contacts"></a>
  <a href="docs/screenshots/preview.webp"><img src="docs/screenshots/preview.webp" width="31%" alt="Incoming call preview with a shaped caller image"></a>
  <a href="docs/screenshots/keypad.webp"><img src="docs/screenshots/keypad.webp" width="31%" alt="Keypad with a call button"></a>
</p>

<p align="center">
  <a href="docs/screenshots/contacts.webp"><img src="docs/screenshots/contacts.webp" width="23%" alt="Contact search and alphabetical index"></a>
  <a href="docs/screenshots/recordings.webp"><img src="docs/screenshots/recordings.webp" width="23%" alt="Call recordings"></a>
  <a href="docs/screenshots/menu.webp"><img src="docs/screenshots/menu.webp" width="23%" alt="Menu tab"></a>
  <a href="docs/screenshots/profile.webp"><img src="docs/screenshots/profile.webp" width="23%" alt="Profile card with private fields hidden"></a>
</p>

<p align="center">
  <a href="docs/screenshots/incoming.webp"><img src="docs/screenshots/incoming.webp" width="31%" alt="Caller photo shapes and answer gestures"></a>
  <a href="docs/screenshots/tools.webp"><img src="docs/screenshots/tools.webp" width="31%" alt="In-call tools"></a>
  <a href="docs/screenshots/ended.webp"><img src="docs/screenshots/ended.webp" width="31%" alt="Call summary and reminders"></a>
</p>

These device screenshots use sample names, avatars and call data to protect privacy.

## Getting started

1. Install the APK on a phone running Android 12 or newer.
2. Choose Flux Phone as your default dialer and grant the permissions needed for contacts and call history.
3. Open **Menu → Home and navigation** to arrange your shortcuts. Use **Appearance Studio** to adjust the look and motion.
4. Tap **Calls**, **Missed** or **Talk time** on Recents to explore call statistics.

## Permissions and optional tools

Contacts and call history populate the dialer. Microphone access is needed for audio features. Recording availability depends on the device and Android configuration. Get everyone’s consent before recording. The standard APK does not install a root module.

## Building from source

The project uses Apktool 2.11.1, Java and Android SDK Build Tools. The main activity is in `smali/app/flux/phone/Main.smali`. The carousel, call buttons and navigation code are in `java_src/app/flux/phone/`. The declarations in `compile_only/` let javac reference the Smali activity. They are excluded from the APK.

Follow the [signed APK workflow](.github/workflows/build.yml) for the complete build. The legacy `build.sh` step alone omits the Java UI classes. The workflow compiles them into `classes2.dex`, packages and aligns the APK, verifies its signature and runs a navigation check on an Android emulator.

Application ID · `app.flux.phone` · [Version history](CHANGELOG.md)
