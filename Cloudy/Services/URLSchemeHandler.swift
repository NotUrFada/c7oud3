//
//  URLSchemeHandler.swift
//  Cloudy
//
//  Handle cloudy://clear?app=Mail so Shortcuts or other apps can clear a cloud.
//

import Foundation

enum URLSchemeHandler {
    /// cloudy://clear?app=Mail  — clear cloud for app named "Mail"
    static func handle(url: URL) -> String? {
        guard url.scheme == "cloudy", url.host == "clear" else { return nil }
        let comp = URLComponents(url: url, resolvingAgainstBaseURL: false)
        return comp?.queryItems?.first(where: { $0.name == "app" })?.value
    }
}
