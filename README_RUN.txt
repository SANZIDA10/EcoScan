EcoScan - how to run (Xcode 26.x, macOS)

1. Unzip. Open EcoScan/EcoScan.xcodeproj  (double click).
2. Wait: Xcode downloads Firebase packages (needs internet). Progress is at the top bar.
   If it does not start: File > Packages > Resolve Package Versions.
3. Choose an iPhone simulator at the top, press Cmd + R.
4. Register with any email + password (min 6 chars).

Already set up for you:
- Bundle ID: com.sanzida.EcoScan (matches Firebase)
- GoogleService-Info.plist is inside the EcoScan folder
- Firebase Auth + Firestore (+ Core) packages
- Keychain Sharing entitlement (EcoScan.entitlements)
- Minimum iOS 17.0

If you see "Signing requires a development team" (real iPhone only):
Target > Signing & Capabilities > Team > pick your Apple ID.
Simulator does not need a team.
If the bundle ID is already taken on that Apple ID, change it in Xcode
AND register that new ID in Firebase (download a new plist).
