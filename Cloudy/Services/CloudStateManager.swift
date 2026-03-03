//
//  CloudStateManager.swift
//  Cloudy
//
//  Persists cloud state so it survives launches and can be shared with the widget (App Group).
//

import Foundation

enum CloudStateManager {
    private static let appGroupID = "group.com.cloudy.shared"
    private static let appsKey = "cloudy.apps"
    private static let cloudCountKey = "cloudy.cloudCount"

    static var store: UserDefaults? {
        UserDefaults(suiteName: appGroupID)
    }

    static var defaults: UserDefaults { store ?? .standard }

    /// Save app list and cloud count for widget.
    static func save(_ apps: [AppItem]) {
        let data = (try? JSONEncoder().encode(apps))
        defaults.set(data, forKey: appsKey)
        let count = apps.filter { $0.cloudLevel != .none }.count
        defaults.set(count, forKey: cloudCountKey)
        defaults.synchronize()
    }

    /// Load app list; returns nil if never saved (use demo).
    static func load() -> [AppItem]? {
        guard let data = defaults.data(forKey: appsKey) else { return nil }
        return try? JSONDecoder().decode([AppItem].self, from: data)
    }

    /// Cloud count for widget (0 if not set).
    static var cloudCount: Int {
        defaults.integer(forKey: cloudCountKey)
    }

    /// Forecast label for widget.
    static var forecastStatus: String {
        let n = cloudCount
        if n == 0 { return "Clear Skies" }
        return n > 4 ? "Mostly Cloudy" : "Partly Cloudy"
    }
}
