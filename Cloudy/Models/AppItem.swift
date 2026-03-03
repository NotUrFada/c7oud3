//
//  AppItem.swift
//  Cloudy
//

import Foundation

/// Represents an app on the "cloudy" home screen. Cloud level = how many / how old notifications (s → xl = angrier, larger, hazier).
enum CloudLevel: String, CaseIterable {
    case none
    case s    // 1–3 notifications, small clear cloud
    case m    // medium
    case l    // large, hazier
    case xl   // many/old, biggest and most blurred
}

struct AppItem: Identifiable, Codable, Equatable {
    var id: UUID
    let name: String
    var cloudLevel: CloudLevel
    let iconColor: String  // hex or asset name

    init(id: UUID = UUID(), name: String, cloudLevel: CloudLevel, iconColor: String) {
        self.id = id
        self.name = name
        self.cloudLevel = cloudLevel
        self.iconColor = iconColor
    }

    enum CodingKeys: String, CodingKey { case id, name, cloudLevel, iconColor }
}

extension AppItem {
    static let demoApps: [AppItem] = [
        AppItem(name: "Mail", cloudLevel: .l, iconColor: "E8EAF6"),
        AppItem(name: "Chat", cloudLevel: .m, iconColor: "E3F2FD"),
        AppItem(name: "Photos", cloudLevel: .none, iconColor: "F3E5F5"),
        AppItem(name: "Social", cloudLevel: .xl, iconColor: "E1F5FE"),
        AppItem(name: "Dates", cloudLevel: .s, iconColor: "FFF3E0"),
        AppItem(name: "Tunes", cloudLevel: .none, iconColor: "FFEBEE"),
        AppItem(name: "Maps", cloudLevel: .none, iconColor: "E0F2F1"),
        AppItem(name: "Web", cloudLevel: .s, iconColor: "FBE9E7"),
        AppItem(name: "Notes", cloudLevel: .none, iconColor: "F1F8E9"),
        AppItem(name: "Health", cloudLevel: .l, iconColor: "FFEBEE"),
        AppItem(name: "Pay", cloudLevel: .none, iconColor: "ECEFF1"),
        AppItem(name: "System", cloudLevel: .none, iconColor: "FAFAFA"),
    ]
}
