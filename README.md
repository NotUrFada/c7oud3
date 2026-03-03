# Cloudy — iOS App

**Notification-Cloud (Visual: Cloud Dancer White)**  
Replaces the anxiety of red notification badges with soft white clouds. The angrier or older the notifications, the larger and hazier the cloud.

> "My phone doesn't scream at me anymore; it just gets a little cloudy."

## Run the iOS app

1. **Open the project** — Double-click **`Cloudy.xcodeproj`** in this folder (or File → Open in Xcode).

2. **Build and run** — Select the **Cloudy** scheme, pick a simulator or device, press **⌘R**.  
   The project already includes the app target, URL scheme (`cloudy://clear?app=...`), and Info.plist. Add an app icon in **Assets.xcassets → AppIcon** if you want a custom icon.


## Project layout

```
Cloudy/
├── CloudyApp.swift          # @main, URL handling, CloudyMainView
├── CloudyViewModel.swift    # App state, persist, clear by name (URL)
├── Models/
│   └── AppItem.swift
├── Theme/
│   └── CloudyTheme.swift
├── Views/
│   └── CloudBadgeView.swift
├── Services/
│   ├── CloudStateManager.swift  # Persist + App Group for widget
│   ├── IconService.swift        # Alternate “cloudy” app icon
│   └── URLSchemeHandler.swift  # cloudy://clear?app=Mail
CloudyWidget/                  # Add to Widget Extension target
└── CloudyWidget.swift        # Forecast widget + open Cloudy
```

## Behavior

- **App grid**: 12 demo apps; some have cloud badges (s / m / l / xl).  
- **Tap an app with a cloud**: Cloud clears with animation; weather card updates (e.g. “Clearing Up”, then “Clear Skies” when none left).  
- **Bottom panel**: Tap the drag handle to expand **Cloud Density** and **Haze Blur** (UI only for now).

## Ways around the iOS limitation

Third-party apps cannot replace other apps' system notification badges. Use these workarounds:

**1. Shortcuts + URL scheme** — In Xcode add URL Type with scheme `cloudy`. In Shortcuts use **Open URL** `cloudy://clear?app=Mail` (use exact name: Mail, Chat, Social, etc.) to clear that app's cloud without opening Cloudy.

**2. Alternate app icon** — In Info.plist add `CFBundleAlternateIcons` → `CloudyIcon`. Add an App Icon set named **CloudyIcon**. When you have clouds, Cloudy can switch to this icon so at least one home-screen icon is a cloud.

**3. Home screen widget** — Add a Widget Extension target and the code in `CloudyWidget/`. Add App Group `group.com.cloudy.shared` to both app and widget. Widget shows Clear Skies / Partly Cloudy / Mostly Cloudy and opens Cloudy when tapped.

**4. Persistence** — State is saved automatically; widget and app stay in sync.

## Web demo

Open `index.html` in a browser for a quick web version of the same concept.
