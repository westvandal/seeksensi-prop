SEEKSENSI PROP - iPhone app (hides status bar + home bar)
==========================================================

WHAT YOU NEED
- A Mac with Xcode installed (free from the Mac App Store)
- An Apple ID (free works; paid developer account = installs last a year)
- The prop iPhone 11 and its USB cable

ONE-TIME PHONE SETUP
1. On the iPhone: Settings > Privacy & Security > Developer Mode > On.
   (The option only appears after the phone has been plugged into a Mac
   running Xcode once.) The phone restarts; confirm "Turn On".

BUILD AND INSTALL
1. Unzip this folder on the Mac. Double-click SeekSensiProp.xcodeproj.
2. In Xcode's left column click the blue "SeekSensiProp" project icon,
   then the "SeekSensiProp" target, then the "Signing & Capabilities" tab.
3. Team: pick your Apple ID (Add an Account... if it is not listed).
4. Bundle Identifier: change "CHANGEME" to anything unique,
   e.g. com.fallenprops.seeksensi
5. Plug in the iPhone, unlock it, tap "Trust This Computer".
6. At the top of Xcode, pick the iPhone as the run destination.
7. Press the Play button (Run). First time only, the phone may refuse to
   open it: Settings > General > VPN & Device Management > tap your
   Apple ID > Trust. Then tap the SeekSensi icon.

HOW LONG IT LASTS
- Free Apple ID: the app stops opening after 7 days. Plug in and press
  Run again (takes a minute). Do this the day before shooting.
- Paid Apple Developer account: 1 year.

ON SET
- No status bar, no clock, no battery. The home bar at the bottom fades
  out after a few seconds and only comes back if the screen is touched
  near the bottom edge.
- A single swipe from any edge will not exit the app (iOS asks for a
  second swipe), so accidental swipes on camera are safe.
- The screen stays awake while the app is open.
- Works offline: images and fonts are inside the app.
- To reset between takes: tap X on the results page, hold backspace
  to clear the search text. Or swipe the app closed from the app
  switcher and reopen it.
- For extra lock-down: Settings > Accessibility > Guided Access > On,
  then triple-click the side button inside the app.

CHANGING THE PROP
The page is in SeekSensiProp/Prop (index.html + images). Swap files
there with the same names, then press Run again.
