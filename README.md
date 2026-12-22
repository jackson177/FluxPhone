# Flux Phone 2.0

Native Android phone app for API 31 and newer. Package `app.flux.phone`. Open the app, grant the default phone role and permissions, and use the banner for full-screen call access if Android asks. Tap a row to manage a contact, tap the phone icon to call, and open Menu to toggle the answer gesture. The recent list reads up to 500 records. The app uses the device's dialer framework, system contacts editor, SMS app and optional voice recognition service. No internet permission. No personal call records are included.

## Build on Linux

Use Java 21, bash, zip, and a sibling sdk/ folder containing Android platform 35 android.jar, the unzipped Android build tools 35.0.0 directory android-15, Eclipse compiler ecj.jar 3.38.0, and standalone r8.jar 8.6.27. SDK may instead point to this folder. LambdaMetafactory.java is a compile-only ECJ compatibility declaration, excluded from the APK. Set KEYSTORE to an absolute path to your own keystore and export KEYPASS with its password. Run ./build.sh. Output is ../FluxPhone-2.0.apk. The signing key is private and excluded from this archive. A different signing key cannot update an existing installation.

The launcher assets use the supplied Expressive Icons pack. Outfit and Material Icons Round licenses are under assets.

## Device tests still needed

Check incoming calls while locked and unlocked, swipe and tap answering, declining, notifications, dual-SIM selection, placing an ordinary call, keypad tones, proximity, hold, Bluetooth, call waiting and returning to recents. Test with a second phone before switching permanently. Restore your previous dialer from Android Settings > Apps > Default apps > Phone app if needed.

## Version 1.1

Added entrance, filter, tab, bottom sheet and call tile transitions. Recycled list rows, skipped repeated call UI rebuilds, reset search to the first result, and limited empty-keypad redial to outgoing numbers. Menu and contact actions now open as bottom sheets.

## Version 1.2

Open the header portrait or Menu > My profile to edit the app-local name, photo, mobile, email, home address, work and notes. Tap Save. The app keeps a cropped private copy of the chosen photo and does not change your system contact. Menu > Contact shapes selects the mask. Initial backgrounds are translucent in all six shapes, including the circle default. Mix assigns shapes by name.

The app draws a matching surface behind system navigation. The active call buttons stay in place as the auxiliary panel expands. On a device, check fast toggling, the keypad on shorter displays, the header profile after restarting, and gesture and three-button navigation.

## Version 1.3

* Tap a row in Contacts or Recents for Call history, Remind me to call, Assign speed dial and Set call poster. Tap a history row for its number and elapsed time. History covers the 500 most recent records on the phone.
* Posters are per number. The picker retains read access to the selected image. Keep the image available. Removing the poster releases access when no other number uses it. Posters are visible on the call screen including when locked.
* Swipe a row right at least 42 percent and release to place a call, or left to open the SMS composer. Menu > Gestures and feedback controls these gestures, Arabic and English T9, haptics, answer mode and compact incoming calls. Haptics respect system settings.
* Use the keypad letters to search contacts. Tap a suggestion to fill the number. Hold an assigned key from 2 to 9 to call directly. Menu > Speed dial manages assignments.
* Menu > Appearance offers AMOLED black and six accents or wallpaper colors.
* The mini call bar is shared by the main tabs. A compact incoming call banner appears in Flux. Other apps use Android's call notification, subject to system policy.
* Menu > Call reminders manages scheduled alerts. The app requests boot completion to restore pending reminders after reboot. Notifications need to be enabled. The system can defer inexact alarms. Tapping the alert only opens the keypad.
* The pure Java tests in tests/Check.java run with assertions enabled alongside src/Digits.java. Verify notification behavior, posters, swipe and call handling on a device before relying on the app.

## Version 1.4

The keypad opens from the floating button in an edge-to-edge window. The surface fills the lower system inset and the keys are padded above it. Pressing a number changes its shape. In-call controls stay in place while a separate panel above them reveals the cached keypad or additional options. Tile selection follows Telecom audio state. The decorative waveform beside the call timer does not use audio input.

Search expands on focus. The back arrow restores the previous tab. Tap a contact for a portrait and primary actions. More actions expands the sheet. Menu opens the full Settings page. Wallpaper and custom accent colors tint the dark surfaces, with AMOLED black available in Appearance.

Run both pure Java checks from this directory with a JDK installed.

    javac -d /tmp/flux-checks src/Digits.java src/Travel.java src/Controls.java src/Ring.java src/Layouts.java src/Artwork.java tests/*.java
    java -ea -cp /tmp/flux-checks app.flux.phone.Check
    java -ea -cp /tmp/flux-checks app.flux.phone.MotionCheck
    java -ea -cp /tmp/flux-checks app.flux.phone.IncomingCheck
    java -ea -cp /tmp/flux-checks app.flux.phone.LayoutCheck
    java -ea -cp /tmp/flux-checks app.flux.phone.ArtCheck

These checks cover calculation logic. Test on real Android hardware for gesture and three-button navigation, keypad open and close during rotation, live calls, headset routing, rapid panel switching, and frame timing. No device testing was performed for this release.

## Version 1.5

Search uses the same color behind the status bar as the expanded search surface. The main keypad uses a short 18dp translation with no scaling. The in-call keypad has wide keys, a digit readout and a hide button. Audio callbacks update the controls directly. Tile press feedback begins on touch, and the selected state follows Android Telecom.

With wallpaper colors enabled, the navigation pill uses the Android dark secondary container and matching foreground on Android 14+, with a tonal fallback on older releases. The pill grows from 40 percent to full width over 180 ms. Appearance includes an optional 243 ms duration and a first-name-only switch. Favorite names default to two lines.

On a phone check both navigation modes, search expansion, very long contact names, fast keypad and speaker changes, Bluetooth calls, DTMF and lock screen calls. The timing values are animation settings. Device latency was not measured.

## Version 1.6

Both keypads share the same connected tiles, horizontal margins and timing. The main keypad keeps Arabic T9 labels, long-press 0 for + and speed dialing. The live keypad sends tones. The panels open over 265 ms and close over 205 ms at normal animation scale. In-call selection animates over 165 ms. Speaker requests go to Telecom immediately on click. The app uses available call endpoints on Android 14 and later with legacy fallback. Switching feedback expires after 1.8 seconds. Check actual latency and proximity behavior with the earpiece, wired and Bluetooth devices.

Menu > Appearance previews colors and AMOLED before Apply theme. Other switches take effect independently. Header collapse and expandable recents start enabled. Tap a recent call to reveal Call, Message, History and Details, or long press for details. The favorites container, floating navigation and blurred photo backgrounds start off. Enabling blur uses the assigned poster or contact photo and may show it while locked.

Menu > List spacing offers Standard, Compact and individual adjustments. Menu > In-call controls lets you swap or replace four actions. More moves beside End call if removed from the row. Menu > Call button shape changes Dial and End call. Call UI preferences take effect on the next call.

The automated checks cover all 23,520 single-slot control changes, keypad geometry, motion calculations, T9 and swipe thresholds. Validate real calls, touch latency and display sizes on hardware.

## Version 1.7

Menu > Incoming calls includes Tap buttons, Slide right, Two-way slide and Swipe up. Try each control on a sample caller, then choose Apply layout. The preview has no connection to Telecom. With touch exploration enabled, buttons are used for accessibility. The full-screen setting is separate from Android's compact incoming call notifications. Older swipe and tap preferences remain the defaults until a layout is chosen.

The floating navigation bar is icon-only. Fixed navigation keeps labels. Contact details and other sheets extend behind the system gesture area. Favorites use the measured inner width. Call controls are larger with a 128 dp centered end button for the pill and rounded styles. The squircle remains compact.

Scrolling uses gesture direction for both the header and keypad. The keypad animates its outline and contents at a fixed layout width. Repeated requests for the same contact image share a decode. Compact list spacing is independent of incoming call presentation.

Before relying on this build, check rapid scroll reversals and contact expansion, gesture navigation and three-button mode, the lock screen, speaker and Bluetooth, plus each answer and decline gesture on a second phone. No hardware validation was performed.

## Version 1.8

In Menu > Incoming calls, select Shaped photo or Full cover and tap Apply layout. Shaped photos have their own mask setting. The three animated rings trace the same path as the photo. Mix chooses a different shape for each new incoming call and keeps the same shape when the call screen is rebuilt. The controls stay inside the system insets while the incoming background extends behind both bars.

Full cover is optional. It displays an assigned poster or contact photo without blur behind the name and controls, even on the lock screen. The center portrait and rings are hidden. Without a picture the screen uses a themed background. The settings preview uses a sample caller and placeholder background. Compact Android notifications retain their system layout.

Test on a physical device with the screen locked and unlocked. Check cutouts, system bar contrast, changing orientations, calls with no photo, posters and the transition to an active call.

## Version 1.9

* Menu > Call screen sets separate answered incoming and outgoing backgrounds. Choose Full cover, Plain with avatar, Blur with avatar or Follow appearance. Call artwork draws behind the system bars and rounded controls. The standard End call button is 184 × 60 dp. The squircle option stays compact. Both dial pads animate numerals and the entered number.
* Adjust name spacing and size, photo brightness and blur, pulse count, speed and thickness, animated edges, control size and floating controls. The animated waveform is decorative. No call audio is captured. Swipe down over the upper half of an unlocked active call to return to Flux Phone and drag the floating return pill vertically. It stays inside the dialer.
* Caller layout and preview is under a contact's More actions. Use it for per-number picture, active background and answer gesture overrides. The simulator uses sample data or a selected caller and never calls Telecom. A missing picture uses a placeholder. Photos may be visible on the lock screen.
* Use More > Audio devices for connected routes. Android 14 and later use Telecom endpoint names. Older releases use the devices exposed by Telecom, with numbered Bluetooth entries or a generic route if access is limited.
* Home and navigation includes two-row favorites, separate masks, statistics, a contact index and three configurable destinations. Long press and drag favorites on Recents to reorder. Recents must remain in one position. Menu stays last.
* Statistics use up to 500 call records. Duplicate review groups shared numbers without merging. Notes are local to a number. Reminders use the existing Android alarm flow. Quick replies open an SMS draft and decline the ringing call when the composer launches. The user sends the draft. Do Not Disturb opens Android schedule settings with system settings fallbacks.
* Personalization offers dark, light, automatic and AMOLED themes, corner scaling, text weight, animation duration, previews and haptics per interaction. Settings backup uses the Android file picker. Only allowlisted preferences are included. Contact order and overrides, profile, notes, messages, reminders, contacts, history and photos are excluded.
* No hardware validation was performed. Test calls on a second device, including lock screen, gesture bars, Bluetooth, DTMF, dual SIM, switching call direction, restoring settings and minimizing. Keep the stock dialer available until tested.

## Version 2.0

Install the APK over version 1.9. The default cover fits the full image on a matching dark canvas. Menu > Call screen > Crop photo to fill screen restores center cropping. No-photo calls use the theme surface. Contact photos use the display image where available and thumbnails otherwise. The simulator includes an illustrated landscape and supports per-contact simulation. The caller card expands its action strip in place. Tap your picture for the read-only profile, or use Menu > Edit my profile.

## Optional native recording

1. Set Flux Phone as the default phone app and open Menu > Call recordings. Check the call audio permission status. A grant is necessary and does not guarantee usable audio on any particular ROM.
2. If unavailable and you already use a compatible root manager, the optional FluxPhone-2.0-Root.zip contains the signed APK under system/priv-app and one permission allowlist. It grants the app sensitive audio capture access. It has no boot scripts or SELinux policy changes. Use a root manager that mounts system files. KernelSU needs an active mounting metamodule. Use the manager's module installer, not recovery. Back up your phone and have a working module removal method before changing system mounts. Reboot and check permission status again. If still unavailable, disable the module and reboot. To remove it, disable or uninstall the module in your manager and reboot. Keep the standard dialer available.
3. Once everyone agrees to recording, during one connected call tap More > Record call, grant microphone access if prompted and confirm. A visible Stop control appears. Leaving the call screen, holding the call, a second call or disconnecting stops recording. If access fails there is no microphone substitute. Android device routing and audio policy can still yield silence or only one side. Verify with a short consenting test call.
4. In Menu > Call recordings, play, export or delete the saved M4A. Files are local in app-private no-backup storage. Uninstalling or clearing data removes them. Export important files first. Exported copies remain outside the app.
5. Developers can run ./root-package.sh after ./build.sh to package the optional module with their own build. Never mix signing keys.

## Checks still needed

No device or emulator was available. Test installation, locked calls, speaker and headset routing, both sides of recorded calls, status bar insets, landscape mode, rapid scrolling, photo quality and profile display before using this as the everyday dialer. The root module has not been boot-tested.
