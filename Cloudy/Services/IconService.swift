//
//  IconService.swift
//  Cloudy
//
//  Optional: Switch to a "cloudy" app icon when you have uncleared clouds,
//  so at least Cloudy's icon isn't a red badge — it's a cloud.
//

import UIKit

enum IconService {
    /// Alternate icon name in Info.plist (e.g. "CloudyIcon"). Set to nil for primary icon.
    private static let cloudyIconName = "CloudyIcon"

    static func updateIcon(cloudCount: Int) {
        guard UIApplication.shared.supportsAlternateIcons else { return }
        let useCloudy = cloudCount > 0
        let name = useCloudy ? cloudyIconName : nil
        let current = UIApplication.shared.alternateIconName
        if (name == nil && current == nil) || (name == current) { return }
        UIApplication.shared.setAlternateIconName(name) { error in
            if let error = error { print("Cloudy: alternate icon error:", error.localizedDescription) }
        }
    }
}
