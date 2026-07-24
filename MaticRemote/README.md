# MaticRemote

A SwiftUI iOS app (targets iOS 17+, built for iPhone 15) that provides a
remote-control interface for a home robot on your local Wi-Fi network:
directional pad, start cleaning / stop / return-to-dock buttons, a speed
slider, and live status (connection, battery, state) polled every 2 seconds.

## Important: about the Matic protocol

Matic does not publish a public local-network control API. There is no
documented way to send it move/clean/dock commands from a third-party app,
so this project ships as a working app **scaffold** rather than a finished
integration:

- The UI, view models, saved-robot list, and status polling are all
  functional as-is.
- The one thing that's a placeholder is `Sources/Networking/RESTRobotTransport.swift`,
  which sends generic JSON-over-HTTP requests to made-up endpoints
  (`/api/v1/move`, `/api/v1/status`, etc.) against whatever host/port you
  enter in the app.

To make this control your actual robot, replace the contents of that one
file (and the endpoint/payload shapes in `RobotCommand.swift` /
`RobotStatus.swift`) with calls that match your robot's real local API —
once you've obtained that from Matic support, a developer program, or by
inspecting your own device's own network traffic. Everything else
(`RobotTransport` protocol, view models, views) is written against the
`RobotTransport` protocol, so swapping the implementation is a one-file
change.

## Project structure

```
MaticRemote/
  project.yml                  # XcodeGen project spec
  Sources/
    App/MaticRemoteApp.swift   # @main entry point
    Models/                    # RobotCommand, RobotStatus
    Networking/                # RobotTransport protocol + REST implementation
    Persistence/                # SavedRobotsStore (UserDefaults)
    ViewModels/                # RobotViewModel
    Views/                     # ConnectView, RemoteControlView, ContentView
    Resources/Assets.xcassets  # App icon / accent color placeholders
```

## Building it

This project uses [XcodeGen](https://github.com/yonaskolb/XcodeGen) to
generate the `.xcodeproj` from `project.yml`, so the repo doesn't carry a
generated Xcode project file.

On a Mac with Xcode installed:

```sh
brew install xcodegen
cd MaticRemote
xcodegen generate
open MaticRemote.xcodeproj
```

Then in Xcode: select an iPhone 15 simulator (or your own iPhone 15 over
USB/Wi-Fi) as the run destination, and Run.

## Using the app

1. Launch the app and enter a name plus your robot's IP address/hostname
   (and port, if not 80) under "Add a robot", then tap **Save & Connect**.
2. Saved robots persist locally and can be reconnected to from the list.
3. Once connected, use the D-pad to drive, the action buttons to start
   cleaning / stop / return to dock, and the slider to set speed.
4. Status (connected/offline, battery %, state) refreshes automatically.

## Not included

- Auto-discovery (e.g. Bonjour/mDNS) of robots on the network — Matic's
  discovery protocol, if any, isn't publicly documented, so this app uses
  manual host/IP entry instead.
- Authentication/pairing with the robot — add this once you know what your
  robot's real API requires.
- HomeKit integration.
