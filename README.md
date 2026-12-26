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
  <a href="docs/screenshots/recents.jpg"><img src="docs/screenshots/recents.jpg" width="31%" alt="Recents with a swipeable favorite card and keypad"></a>
  <a href="docs/screenshots/contacts.jpg"><img src="docs/screenshots/contacts.jpg" width="31%" alt="Contacts with alphabetical navigation"></a>
  <a href="docs/screenshots/menu.jpg"><img src="docs/screenshots/menu.jpg" width="31%" alt="Menu tab with appearance and calling settings"></a>
</p>

Captured on an Android 14 emulator with fictional contacts and call history.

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
