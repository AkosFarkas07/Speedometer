# Speedometer

Super simple iPhone app that shows your current speed using GPS. Perfect for checking how fast you're going on a train, in a car, or walking.

## Features
- Large, easy-to-read speed display
- Toggle between km/h and mph
- Uses Core Location for real-time GPS speed

## How to run
1. Open Xcode and create a new project:
   - Choose **App** template
   - Product Name: `Speedometer`
   - Interface: **SwiftUI**
   - Language: **Swift**
   - Uncheck "Include Tests" if you want (optional)

2. Delete the default `ContentView.swift` and `SpeedometerApp.swift` (or whatever the app file is called) from the project.

3. Download or copy the following files from this repo into your project (drag them into the Xcode project navigator and make sure "Copy items if needed" is checked):
   - `SpeedometerApp.swift`
   - `ContentView.swift`
   - `LocationManager.swift`

4. Add the location permission description:
   - Select your project in the navigator → select the app target → **Info** tab
   - Add a new key: `Privacy - Location When In Use Usage Description`
   - Value: `This app needs your location to show your current speed.`

   (You can also copy the key from the included `Info.plist`.)

5. Build and run on a real iPhone (the simulator does not provide realistic GPS speed).

## Notes
- Speed is only accurate when the device is moving. When stationary it may show 0 or a small value.
- Accuracy improves outdoors with a clear view of the sky.
- The app requests "When In Use" location permission.

Enjoy!
