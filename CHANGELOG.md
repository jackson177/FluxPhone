# Flux Phone 2.0 → 2.8

versionCode 11 → 19, versionName 2.0 → 2.8. minSdk 31 and targetSdk 35 are unchanged. Both APKs use the same signing certificate.

Based on static analysis of the two APKs. Nothing was run, and the feature descriptions come mainly from class names, method names and UI strings. It covers releases 2.1 to 2.8 as one change.

## Manifest
- New permissions: INTERNET, FOREGROUND_SERVICE, FOREGROUND_SERVICE_PHONE_CALL, VIBRATE, USE_BIOMETRIC, READ_PRECISE_PHONE_STATE, POST_PROMOTED_NOTIFICATIONS.
- New components: `AppPanel` activity, `AppAlerts` notification listener, `Filter` call screening service.
- Call activity gains picture-in-picture; call service gains `phoneCall` foreground type and self-managed call support.
- Query added for speech recognition services.

## New features and their classes
- Flux AI: summaries, titles, questions about transcripts, reply rewriting (`FluxAI`, `Brain`, `Insights`). Optional OpenAI (gpt-4.1-mini) with the user's own key, held in memory for 30 minutes.
- Offline transcription, live captions and translation (`AudioTools`, `CaptionSession`, `DeviceTranslation`).
- Flux Connect: call alerts and controls for WhatsApp, Telegram, Instagram and others (`Connect`, `AppAlerts`, `AppPanel`, `AppSource`).
- Import call history from Telegram or WhatsApp exports (`CallImport`, `OldCalls`, `ImportStore`).
- Call screening, blocked prefixes, silencing unknown or unverified callers (`Filter`, `Rules`).
- Flip to silence and lift to answer (`CallMotion`).
- Call notifications and audio routes (`CallAlerts`, `Routes`, `Line`).
- Recent calls handling and animated icons (`Recents`, `AnimatedIcon`).

## Changes to existing areas
- `Main`: Appearance Studio, recording library with lock, pinning and retention, per-contact automatic recording with consent, personal archive export, contact linking, diagnostics.
- `Live`: picture-in-picture, redesigned audio picker, decline with message, result screen, busy tones and vibration.
- `Recorder`: bookmarks, quality and source settings.
- `Base`, `Motion`, `Action`: dialogs, fonts, motion styles, mute and silence actions.

## Assets and resources
- New fonts: `active.ttf`, `controls.ttf`, `nav.ttf`; new `Symbols-NOTICE.txt`.
- New drawables: `ic_call_status`, `ig`, `tg`, `wa`; `resources.arsc` changed.

## Cautions
- Sign with your original release keystore, or the update will not install over 2.0.
- Main reads the `fluxphone_capture` Magisk module through root. Its files are in `root/`; package it with `root-package.sh`.
