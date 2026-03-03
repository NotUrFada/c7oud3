//
//  CloudyViewModel.swift
//  Cloudy
//

import SwiftUI

final class CloudyViewModel: ObservableObject {
    @Published var apps: [AppItem]

    init() {
        self.apps = CloudStateManager.load() ?? AppItem.demoApps
        CloudStateManager.save(apps)
        IconService.updateIcon(cloudCount: cloudCount)
    }

    var cloudCount: Int { apps.filter { $0.cloudLevel != .none }.count }

    func clearCloud(for id: AppItem.ID) {
        guard let i = apps.firstIndex(where: { $0.id == id }), apps[i].cloudLevel != .none else { return }
        apps[i].cloudLevel = .none
        persistAndUpdateIcon()
    }

    /// Clear by app name (e.g. from URL scheme cloudy://clear?app=Mail).
    func clearCloud(byName name: String) {
        guard let i = apps.firstIndex(where: { $0.name.lowercased() == name.lowercased() }), apps[i].cloudLevel != .none else { return }
        apps[i].cloudLevel = .none
        persistAndUpdateIcon()
    }

    private func persistAndUpdateIcon() {
        CloudStateManager.save(apps)
        IconService.updateIcon(cloudCount: cloudCount)
    }
}
