## Flux Phone 2.35

- **Actually pause music instead of only muting it during calls (`FluxCards.pauseActiveMediaSessions`, `recheckMusicPause`)**:
  - Sends direct `MediaController.dispatchMediaButtonEvent(KEYCODE_MEDIA_PAUSE)` on retries for players that ignore `transportControls.pause()` or `AudioManager.dispatchMediaKeyEvent()`.
  - Adds a `KEYCODE_MEDIA_PLAY_PAUSE` fallback at `700 ms` if `isMusicActive()` is still `true` after `KEYCODE_MEDIA_PAUSE`, plus a third pause check at `1500 ms` so tracks stay paused at their exact timestamp (e.g. `1:12`) instead of playing silently while muted.

---

## Flux Phone 2.34

- **Stable tabs.** Recents, Recordings and Contacts now fade in without sliding sideways. Switching tabs quickly can no longer leave the list shifted to one side. The navigation pill still moves.
- **New favorite call buttons.** A rounded white receiver and two ringing arcs sit on a dark center. Each contact’s color frames the button, starting with a two-petal shape. The button springs into place when you swipe between favorites.

---

# Flux Phone 2.32 → 2.33

Version code 44 · Android 12+

Menu now lives in the navigation bar. Open it to change settings, switch directly to Contacts, then come back to the same place in Menu. Back takes you to Recents.

- A new three-line Menu icon fills as the selection pill arrives. The moving pill follows your chosen tab order.
- Favorite cards have larger handset icons and spring feedback when you swipe or press. A canceled swipe returns to the selected contact.
- The Calls, Missed and Talk time segments respond to touch. The Keypad button expands faster on the way back up.
- The header has a smaller Flux logo and keeps the accent ring around your profile photo.

---

# Flux Phone 2.31 → 2.32

versionCode 42 → 43, versionName 2.31 → 2.32.

## Bug fix
- **Auto-resume music after call ends (`FluxCards.holdCallAudio`, `releaseCallAudio`, `resumePausedMedia`)**:
  - Tracks the exact active `MediaController` package that was paused when a cellular call started (`pausedMusic` / `pausedMediaPkg`).
  - After the call ends and audio focus is abandoned, waits `600 ms` (so car Bluetooth A2DP finishes re-routing from call mode back to media mode) and resumes playback via `MediaController.getTransportControls().play()`, falling back to `KEYCODE_MEDIA_PLAY` + `musicservicecommand` (`"play"`).
  - Does nothing if no music was playing when the call started, and cancels the pending resume if a new call starts immediately.

---

# Flux Phone 2.30 → 2.31

versionCode 41 → 42, versionName 2.30 → 2.31.

## Layout options
- **"Stats above favorites" toggle (`Main.smali`, `CardBridge.mountFavorites`)**: Added a switch right below **Call statistics card** to move the `Calls | Missed | Talk time` segmented strip above the favorite hero cards and directly below the search bar.

---

# Flux Phone 2.29 → 2.30

versionCode 40 → 41, versionName 2.29 → 2.30.

## Incoming calls
- **Unified "Pop up when unlocked" for ALL calls (`FluxCards.useFullScreenForCall`, `AppAlerts.publish`, `Line.smali`)**:
  - Removed the duplicate switch from **3rd party calls**.
  - **Menu → Incoming calls → Pop up when unlocked** (`compact`) now controls **both cellular calls and 3rd-party calls (WhatsApp / Telegram / Instagram)** — ON shows a pop-up notification when unlocked, OFF shows fullscreen even while unlocked.

---

# Flux Phone 2.28 → 2.29

versionCode 39 → 40, versionName 2.28 → 2.29.

## Incoming calls
- **Popup vs. Fullscreen while unlocked (`FluxCards.fullScreenWhenUnlocked`, `Line.smali`)**: Added a **"Fullscreen when unlocked"** MD3E switch inside **3rd party calls** settings (OFF = pop-up notification while phone is unlocked, ON = fullscreen call screen even while unlocked).

---

# Flux Phone 2.27 → 2.28

versionCode 38 → 39, versionName 2.27 → 2.28.

## 3rd-party call history
- **Always show the Call button on 3rd-party call rows (`Main$RowHolder.smali`)**: WhatsApp, Telegram, and Instagram rows in Recents now always show the phone/call icon instead of the history icon on Android < 16.
- **Direct 3rd-party callback fallback (`FluxCards.openThirdPartyCallback`, `Connect.callback`)**: Tapping the call button on a 3rd-party call row on Android < 16 now opens WhatsApp directly to the contact (or launches Telegram/Instagram) instead of failing with "unavailable".

---

# Flux Phone 2.26 → 2.27

versionCode 37 → 38, versionName 2.26 → 2.27.

## 3rd-party call bridge
- **Exported `AppPanel` (`AndroidManifest.xml`)**: Allows the **Flux Calls Bridge** LSPosed module to redirect outgoing and active WhatsApp / Telegram / Instagram calls directly to Flux Phone's call screen overlay.

---

# Flux Phone 2.25 → 2.26

versionCode 36 → 37, versionName 2.25 → 2.26.

## UI polish
- **MD3E Expressive switches in "3rd party calls" (`FluxCards.Md3eSwitch`)**: Replaced the stock Android `Switch` widgets with custom animated Material 3 Expressive pill switches (outline-to-filled track transition, morphing/stretching thumb, animated checkmark glyph, and haptic feedback).

---

# Flux Phone 2.24 → 2.25

versionCode 35 → 36, versionName 2.24 → 2.25.

## Fixes & Features
- **Fixed car Bluetooth music continuing during cellular calls (`FluxCards.holdCallAudio`, `pauseActiveMediaSessions`)**:
  - Uses `MediaSessionManager.getActiveSessions(AppAlerts)` to call `transportControls.pause()` directly on every active music session (Spotify, YouTube Music, Apple Music, Samsung Music, etc.) in addition to `AUDIOFOCUS_GAIN_TRANSIENT_EXCLUSIVE`, `KEYCODE_MEDIA_PAUSE`, and the pause broadcast.
  - Adds a safe temporary `STREAM_MUSIC` mute fallback (`ADJUST_MUTE`) if audio is still playing at `+700 ms`, automatically unmuted (`ADJUST_UNMUTE`) when the call ends.
- **Fixed 3rd-party call microphone muted after answering (`CallFocus.holdIfCellular`, `Line`, `Line$1`)**:
  - Never acquires `AUDIOFOCUS_GAIN_TRANSIENT_EXCLUSIVE` or mutes music for self-managed VoIP calls (WhatsApp, Telegram, Instagram), releasing focus immediately so those apps keep full mic and audio control.
- **New "3rd party calls" section (`FluxCards.openThirdPartyCallsSheet`, `ThirdPartyOpenRun`, `Connect.overlayAllowed`, `AppAlerts.publish`)**:
  - Added a dedicated **3rd party calls** menu item under Settings with toggles to enable or disable the Flux Phone call screen UI overlay independently for **WhatsApp**, **Telegram**, and **Instagram**.

---

# Flux Phone 2.23 → 2.24

versionCode 34 → 35, versionName 2.23 → 2.24.

## Fixes
- **Car Bluetooth music keeps playing when answering on earpiece or speaker (`FluxCards.holdCallAudio`, `CallFocus`, `Line`, `Line$1`)**:
  - Re-asserts `AUDIOFOCUS_GAIN_TRANSIENT_EXCLUSIVE` (`USAGE_VOICE_COMMUNICATION`, `setWillPauseWhenDucked(true)`) and sends `KEYCODE_MEDIA_PAUSE` + `com.android.music.musicservicecommand` (`command=pause`) whenever a call is **added**, **answered (`STATE_ACTIVE`)**, or **routed to earpiece or phone speaker** (`onCallEndpointChanged` / `onCallAudioStateChanged`).
  - Adds two short delayed follow-up checks (`+250 ms` and `+700 ms`, cancelled immediately when the call ends) to catch car head units and music players that resume A2DP after the SCO/earpiece transition.

---

# Flux Phone 2.22 → 2.23

versionCode 33 → 34, versionName 2.22 → 2.23.

## Performance
- **Instant Arabic search & typing (`FluxCards.fastNorm`, `FluxCards.fastMatches`, `Insights.norm`)**:
  - Replaced `Insights.norm()`'s 3 per-row regex `replaceAll(...)` calls (diacritics/tatweel, Alef variants `أ إ آ → ا`, non-letter collapse) with a single-pass zero-regex character loop.
  - Added an `LruCache<String, String>` (`NORM_CACHE`, 2048 entries) so every Arabic contact name is normalized **once** instead of thousands of times per keystroke.
  - Arabic search now handles `أ/إ/آ → ا`, `ى → ي`, diacritics stripping, and multi-term matching right inside `FluxCards.fastMatches()`, completely removing the slow `Insights.matches()` fallback loop.

---

# Flux Phone 2.21 → 2.22

versionCode 32 → 33, versionName 2.21 → 2.22.

## Performance
- **Instant IME typing & deleting in Search (`Main.smali`)**:
  - Configured the search `EditText` with `TYPE_CLASS_TEXT | TYPE_TEXT_VARIATION_FILTER | TYPE_TEXT_FLAG_NO_SUGGESTIONS` (`0x800b1`) to eliminate keyboard spellcheck, composing spans, and prediction lag on every keystroke and backspace.
  - Skips `top.removeAllViews()` in `Main.refresh()` when the header container is already empty to avoid redundant view-tree invalidations while typing.

---

# Flux Phone 2.20 → 2.21

versionCode 31 → 32, versionName 2.20 → 2.21.

## Performance
- **Smoother rapid typing & deleting (`FluxCards.scheduleSearch`, `SearchRefreshRun`)**:
  - Tuned search coalescing delay from `45 ms` to **`140 ms`** so rapid typing and holding backspace coalesce into a single refresh instead of running mid-word.
  - Only calls `ListView.setSelection(0)` when not already scrolled to the top, preventing redundant list layout/recycling resets.

---

# Flux Phone 2.19 → 2.20

versionCode 30 → 31, versionName 2.19 → 2.20.

## Performance
- **Silky-smooth typing & deleting in Search (`Main$6`, `SearchRefreshRun`, `FluxCards.scheduleSearch`)**:
  - Coalesced rapid typing and backspace events off the synchronous IME commit frame (`45 ms` debounce, instant when cleared to empty) so letters appear and delete with zero stutter.
  - Stopped calling `voice.setText(...)` and `voice.setContentDescription(...)` on every single character when the empty/non-empty state hasn't changed, eliminating unnecessary search bar relayouts during typing.

---

# Flux Phone 2.18 → 2.19

versionCode 29 → 30, versionName 2.18 → 2.19.

## Performance
- **Instant search & contacts filtering (`FluxCards.fastMatches`, `Main.matches`)**: Eliminated two per-row `String.matches(...)` regex compilations (`.*[\u0621-\u064a].*` and `[+0-9 ()-]+`), repeated `toLowerCase()`, and repeated `PhoneNumberUtils.normalizeNumber(...)` calls that ran for every contact and call-log entry on every single keystroke. Query flags and normalized digits are now cached once per query with zero-allocation ASCII/Unicode substring scanning, keeping Arabic fuzzy matching intact.

---

# Flux Phone 2.17 → 2.18

versionCode 28 → 29, versionName 2.17 → 2.18.

## UI polish
- **Tighter profile ring gap (`UiTweaks.applyProfileRing`)**: Reduced the breathing gap between the dynamic accent ring and the profile photo from `3 dp` to **`2 dp`** to match Flux Calculator, Flux Gallery, and Flux Notes.

---

# Flux Phone 2.16 → 2.17

versionCode 27 → 28, versionName 2.16 → 2.17.

## Hero carousel & Call Statistics fixes
- **Aligned card width with search bar (`FluxCards.buildFavoritesCarousel`)**: Removed duplicate `14 dp` inner padding so the hero carousel aligns edge-to-edge with the search bar above and stats strip below.
- **20% shorter hero card height (`FluxCards.buildFavoritesCarousel`)**: Adjusted height ratio from `0.84×` to `0.67×` of active width (`200–230 dp`).
- **Fixed 3rd-card vertical pill jump (`PeekCarousel.applyPositions`)**: Removed the `weightFrac > 0.05f` gap cliff that caused the gap to snap from `10 dp` to `0 dp` at the end of a swipe. The exiting card's gap now shrinks linearly with `1 + dist`, and the incoming 3rd vertical pill keeps a constant `peekPx` width as it glides smoothly in from the right edge.
- **Fixed stacked Call Statistics sheets (`Main.stats`)**: Used `statsCardLegacy` inside the Call Statistics sheet so tapping `Calls`, `Missed`, or `Talk time` inside it no longer stacks duplicate sheets; swiping back always returns directly to Home.

---

# Flux Phone 2.15 → 2.16

versionCode 26 → 27, versionName 2.15 → 2.16.

## Hero cards polish & navigation fixes
- **Matched Flux Gallery hero card proportions (`FluxCards.buildFavoritesCarousel`)**: Cards now scale dynamically to `activeW × 0.84` (`252–290 dp` height, `32 dp` active corners / `30 dp` peek pill corners, `60 dp` peek width) to match Flux Gallery's tall near-square hero cards.
- **Zero-jank smooth sneak-peek swiping (`RoundedClipCard`, `PeekCarousel`, `DotsIndicator`)**: Eliminated all `measure()`, `layout()`, and `setLayoutParams()` calls during swipe/settle animations. Cards now stay at fixed layout bounds and morph via pure GPU `translationX`, `Canvas.clipPath`, photo center-parallax, and a single custom Canvas-drawn dot indicator.
- **Unique MD3E call button shape per person (`Md3eCallButton`)**: Each card now rotates through 7 distinct expressive Material 3 shapes (`8-lobe cookie`, `4-leaf clover`, `squircle`, `6-lobe scallop`, `12-lobe sunburst`, `rotated gem`, `5-lobe blossom`), each tinted from the person's cover photo.
- **Removed top-right options button; long-press card for menu**: Removed `⋯` from every card for a cleaner hero photo. Tapping and holding any card now triggers haptic feedback and opens the exact same contact menu.
- **Eliminated stats tabs flicker (`FluxCards.buildStatsTabs`)**: Removed layout weight/color mutation on click so tapping `Calls`, `Missed`, or `Talk time` opens Statistics cleanly with zero flicker.
- **Back gesture returns to Home tab (`Main.onBackPressed`)**: Swiping back from Recordings, Contacts, or Menu now returns smoothly to the Recents/Home tab instead of exiting the app.

---

# Flux Phone 2.14 → 2.15

versionCode 25 → 26, versionName 2.14 → 2.15.

## Fixes & MD3E carousel polish
- **Fixed `All calls` / `Missed` segmented tabs (`Main.smali`)**: Restored `v4 = 6` (`6 dp` icon-to-label gap) before jumping to `:goto_b` after mounting favorite hero cards; previously `v4` remained `-1` (`MATCH_PARENT`), which pushed both text labels off-screen and shifted the icons left.
- **Bigger hero cards matching Flux Gallery (`FluxCards.java`)**: Increased card height from `168 dp` to `196 dp` (`30 dp` active corners, `28 dp` vertical peek pill, `58 dp` peek width, `10 dp` gap).
- **Smooth non-bouncing sneak-peek carousel (`FluxCards.PeekCarousel`)**: Replaced `HorizontalScrollView` with a touch-driven morphing carousel matching Flux Gallery / Flux Notes / Flux Files. The next card peeks as a vertical rounded pill and smoothly expands into the active card on drag or flick using `PathInterpolator(0.2, 0, 0, 1)` — **no bounce, no overshoot, no zoom**, with clean overlay fade and smoothly interpolated dot/pill indicators.
- **MD3E call button & crisp vector phone icon (`FluxCards.Md3eCallButton`)**: Replaced the font glyph and rounded square with a custom-drawn 8-lobe MD3E scalloped cookie silhouette (`56×56 dp`) dynamically tinted from the cover photo, housing a crisp Material 3 rounded vector phone handset.
- **Stats strip opens full Statistics (`FluxCards.buildStatsTabs`)**: Tapping any segment (`Calls`, `Missed`, or `Talk time`) now opens the dedicated Statistics view immediately.
- **Higher-resolution favorite photos (`FluxCards.decodeHighRes`)**: Attempts full `display_photo` resolution for contact URIs and decodes up to `1080 px` (up from `540 px`), with a `24 MB` `LruCache`.

---

# Flux Phone 2.13 → 2.14

versionCode 24 → 25, versionName 2.13 → 2.14.

## UI polish
- **Search bar icons (`FluxCards.styleSearchLeftIcon`, `styleSearchVoiceButton`)**: Swapped to match Flux Notes exactly — left search icon now has the dynamic accent pill background (`22 dp` outer / `12 dp` inner corners, `52×44 dp`), and the right voice search icon has **no background**.

---

# Flux Phone 2.12 → 2.13

versionCode 23 → 24, versionName 2.12 → 2.13.

## MD3E UI overhaul (inspired by Flux Notes, Flux Gallery & Flux Play)
- **Favorite people hero carousel (`FluxCards.buildFavoritesCarousel`, `CardBridge`)**: Replaced the small favorite circles with full-bleed rounded hero cards (`28 dp` corners, peeking next card, animated dot/pill indicators). Each card displays the **name at top-left**, **frosted options button (`⋯`) at top-right**, cover photo with subtle top/bottom scrim (or tonal fallback), and a **call button at bottom-right dynamically tinted from the person's cover photo**.
- **Connected stats segmented tabs (`FluxCards.buildStatsTabs`, `CardBridge`)**: Restyled `Calls | Missed | Talk time` into Flux Notes / Flux Gallery-style connected MD3E tabs (`28 dp` outer capsule, `24 dp` outer / `8 dp` inner corners, active accent pill highlight, tap active tab or long-press to open full Statistics).
- **Flux Notes-style search bar (`FluxCards.styleSearchVoiceButton`)**: Kept the left search icon with **no background** and styled the right voice search icon with a rounded-squircle accent background (`50×44 dp`, `14 dp` corners).

---

# Flux Phone 2.11 → 2.12

versionCode 22 → 23, versionName 2.11 → 2.12.

## Features & MD3E polish
- **Gemini AI support (`Brain`)**: Flux AI now auto-detects Gemini API keys (starting with `AIza`) and routes them to `gemini-2.5-flash` via Google's OpenAI-compatible endpoint (`generativelanguage.googleapis.com`), skipping OpenAI's `store` field. OpenAI (`sk-...`) keys continue working as before.
- **Keypad squish & glow sliders (`UiTweaks`, `SquishPad`)**: Added **Keypad squish** (`padSquish`, `0–150%`, default `100%`) and **Keypad glow** (`padGlow`, `0–100%`, default `64%`) sliders inside Appearance Studio.

---

# Flux Phone 2.10 → 2.11

versionCode 21 → 22, versionName 2.10 → 2.11.

## UI polish
- **Dialpad spacing (`UiTweaks.mountSquishPad`)**: Added a `14 dp` bottom margin below `SquishPad` so there is clean breathing room between the bottom row of keys (`*`, `0`, `#`) and the Call button.

---

# Flux Phone 2.9 → 2.10

versionCode 20 → 21, versionName 2.9 → 2.10.

## UI improvements
- **Flux Gallery-style dynamic profile ring (`UiTweaks.applyProfileRing`, `Main.paintMe`)**: Transparent outer oval ring in dynamic `accent` color (default `2 dp`, adjustable `0–6 dp`) with a crisp `3 dp` gap between the ring and the circular profile photo inside.
- **Flux Calculator squiggly keypad animation (`SquishPad`, `Base.showPad`, `UiTweaks.mountSquishPad`)**: Ported the elastic press and swipe animation from Flux Calculator — keys expand/compress neighboring rows and columns with `OvershootInterpolator(1.25f)` (340 ms), morph smoothly toward pill corners, show a dynamic accent radial border glow following your finger (fading over 210 ms), and support sliding across keys with haptic feedback.

---

# Flux Phone 2.8 → 2.9

versionCode 19 → 20, versionName 2.8 → 2.9.

## Bug fixes
- **Bluetooth car call audio focus (`CallFocus`, `Line`)**: Acquire `AUDIOFOCUS_GAIN_TRANSIENT_EXCLUSIVE` (`USAGE_VOICE_COMMUNICATION`, `CONTENT_TYPE_SPEECH`) when calls start and when switching audio route to earpiece or speaker; dispatch `KEYCODE_MEDIA_PAUSE` if music is still active so media does not keep playing through the phone while connected to a car over Bluetooth. Release audio focus when the call ends or the service is destroyed.
- **Flux Connect transparent system bars (`AppPanel`)**: Override `topSurface()` and `bottomSurface()` to return `0` so the status bar and navigation bar are fully transparent on WhatsApp, Telegram, and Instagram call screens (matching `Live`).
- **Call audio route arrow spacing (`AnimatedIcon`)**: Shift the route icon slightly left (`-3.4f`), adjust symbol scale (`0.78f`), and move the dropdown chevron arrow right (`10.8f`–`15.2f`) so it is no longer crowded next to the speaker/Bluetooth icon.

## UI improvements
- **Header launcher icon without circle background (`Base.logo`, `UiTweaks`)**: Removed the circular background behind the top-left header icon and added a **Themed header icon** toggle in Appearance Studio (`headerIconThemed`, default on = dynamic accent monochrome icon, off = original unthemed launcher icon foreground).
- **Dynamic profile ring with adjustable thickness (`Main.paintMe`, `UiTweaks`)**: Added a dynamic accent-colored ring around the profile avatar in the header with a **Profile ring thickness** slider (`profileRing`, `0–6 dp`, default `2 dp`) in Appearance Studio.
- **Recordings nav tab icon (`Main.navbar`, `ic_rec_outline`, `ic_rec_filled`)**: Recordings tab now uses an unfilled outline microphone icon when unselected and a filled microphone icon when selected.

---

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
