<p align="center">
  <img src="docs/icon.svg" width="128" alt="Flux Phone app icon">
</p>

<h1 align="center">Flux Phone</h1>

<p align="center">An Android dialer with favorite contacts, call history, a keypad and call statistics.</p>

<p align="center">
  <img src="https://img.shields.io/badge/Android-12%2B-3DDC84?style=flat-square&logo=android&logoColor=white" alt="Android 12 or newer">
  <img src="https://img.shields.io/badge/Version-2.34-367AFA?style=flat-square" alt="Version 2.34">
</p>

<p align="center">
  <a href="https://github.com/jackson177/FluxPhone/releases/download/v2.34/FluxPhone.apk"><img src="https://img.shields.io/badge/Download-Flux%20Phone%202.34-367AFA?style=for-the-badge&logo=android&logoColor=white" alt="Download Flux Phone 2.34"></a>
</p>

<p align="center">
  <a href="https://github.com/jackson177/FluxPhone/releases/tag/v2.34">Release notes and checksum</a> ·
  <a href="https://github.com/jackson177/FluxPhone/issues">Report an issue</a>
</p>

<p align="center">
  <a href="#screenshots">Screenshots</a> ·
  <a href="#getting-started">Getting started</a> ·
  <a href="#permissions-and-optional-tools">Permissions</a> ·
  <a href="#building-from-source">Build</a>
</p>

## Screenshots

<table>
  <tr>
    <td align="center" valign="top" width="33%">
      <a href="docs/screenshots/recents.webp"><img src="docs/screenshots/recents.webp" width="250" alt="Recents screen in Flux Phone"></a><br>
      <strong>Recents</strong><br>
      <sub>Favorite contacts, call statistics and today’s history.</sub>
    </td>
    <td align="center" valign="top" width="33%">
      <a href="docs/screenshots/preview.webp"><img src="docs/screenshots/preview.webp" width="250" alt="Incoming call screen in Flux Phone"></a><br>
      <strong>Incoming call</strong><br>
      <sub>Caller artwork with a slide to answer.</sub>
    </td>
    <td align="center" valign="top" width="33%">
      <a href="docs/screenshots/keypad.webp"><img src="docs/screenshots/keypad.webp" width="250" alt="Keypad screen in Flux Phone"></a><br>
      <strong>Keypad</strong><br>
      <sub>Dial a number without leaving your recents.</sub>
    </td>
  </tr>
</table>

<details>
<summary><strong>See 7 more screenshots</strong></summary>
<br>

<table>
  <tr>
    <td align="center" valign="top" width="33%">
      <a href="docs/screenshots/contacts.webp"><img src="docs/screenshots/contacts.webp" width="250" alt="Contacts screen in Flux Phone"></a><br>
      <strong>Contacts</strong><br>
      <sub>Search and jump through the alphabetical index.</sub>
    </td>
    <td align="center" valign="top" width="33%">
      <a href="docs/screenshots/recordings.webp"><img src="docs/screenshots/recordings.webp" width="250" alt="Recordings screen in Flux Phone"></a><br>
      <strong>Recordings</strong><br>
      <sub>Find and play your call recordings.</sub>
    </td>
    <td align="center" valign="top" width="33%">
      <a href="docs/screenshots/menu.webp"><img src="docs/screenshots/menu.webp" width="250" alt="Menu screen in Flux Phone"></a><br>
      <strong>Menu</strong><br>
      <sub>Appearance, navigation and calling settings.</sub>
    </td>
  </tr>
  <tr>
    <td align="center" valign="top" width="33%">
      <a href="docs/screenshots/tools.webp"><img src="docs/screenshots/tools.webp" width="250" alt="In-call tools screen in Flux Phone"></a><br>
      <strong>In-call tools</strong><br>
      <sub>Record, hold, add a call or take notes.</sub>
    </td>
    <td align="center" valign="top" width="33%">
      <a href="docs/screenshots/ended.webp"><img src="docs/screenshots/ended.webp" width="250" alt="Call ended screen in Flux Phone"></a><br>
      <strong>Call ended</strong><br>
      <sub>Call back, set a reminder or add notes.</sub>
    </td>
    <td align="center" valign="top" width="33%">
      <a href="docs/screenshots/incoming.webp"><img src="docs/screenshots/incoming.webp" width="250" alt="Call layout screen in Flux Phone"></a><br>
      <strong>Call layout</strong><br>
      <sub>Choose a photo shape and an answer gesture.</sub>
    </td>
  </tr>
  <tr>
    <td align="center" valign="top" width="33%">
      <a href="docs/screenshots/profile.webp"><img src="docs/screenshots/profile.webp" width="250" alt="Profile screen in Flux Phone"></a><br>
      <strong>Profile</strong><br>
      <sub>Your contact card, shown with private fields hidden.</sub>
    </td>
  </tr>
</table>

</details>

These device screenshots use sample names, avatars and call data to protect privacy.

<details>
<summary><strong>New in 2.34</strong></summary>

Switching between Recents, Recordings and Contacts keeps the list centered. Favorite cards now have two-tone ringing handset icons with photo-colored frames.

**Menu is a full tab.** Switch to Contacts or Recents without closing a sheet. Return to Menu to pick up where you left off. The three-line icon fills as the selection pill reaches it.

Swipe through your favorites to see each contact’s call button spring into place. Press and hold a card for contact options. Tapping the active card or its handset places a call.

</details>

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
