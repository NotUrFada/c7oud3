//
//  CloudyWidget.swift
//  CloudyWidget
//
//  Add this file to a Widget Extension target. In the app target, enable App Group "group.com.cloudy.shared".
//  Shows forecast (Clear Skies / Partly Cloudy / Mostly Cloudy) and opens Cloudy when tapped.
//

import WidgetKit
import SwiftUI

private let appGroupID = "group.com.cloudy.shared"
private let cloudCountKey = "cloudy.cloudCount"

struct CloudyWidgetEntry: TimelineEntry {
    let date: Date
    let cloudCount: Int
}

struct CloudyWidgetProvider: TimelineProvider {
    func placeholder(in context: Context) -> CloudyWidgetEntry {
        CloudyWidgetEntry(date: Date(), cloudCount: 3)
    }

    func getSnapshot(in context: Context, completion: @escaping (CloudyWidgetEntry) -> Void) {
        let store = UserDefaults(suiteName: appGroupID)
        let count = store?.integer(forKey: cloudCountKey) ?? 0
        completion(CloudyWidgetEntry(date: Date(), cloudCount: count))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<CloudyWidgetEntry>) -> Void) {
        let store = UserDefaults(suiteName: appGroupID)
        let count = store?.integer(forKey: cloudCountKey) ?? 0
        let entry = CloudyWidgetEntry(date: Date(), cloudCount: count)
        let next = Date().addingTimeInterval(300) // refresh in 5 min
        completion(Timeline(entries: [entry], policy: .after(next)))
    }
}

struct CloudyWidgetEntryView: View {
    var entry: CloudyWidgetEntry
    @Environment(\.widgetFamily) var family

    private var status: String {
        if entry.cloudCount == 0 { return "Clear Skies" }
        return entry.cloudCount > 4 ? "Mostly Cloudy" : "Partly Cloudy"
    }

    var body: some View {
        Link(destination: URL(string: "cloudy://open")!) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Cloudy")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(status)
                    .font(.headline)
                if family == .systemMedium {
                    Text(entry.cloudCount == 0 ? "No red bubbles. No anxiety." : "\(entry.cloudCount) clouds — tap to clear")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        }
    }
}

struct CloudyWidget: Widget {
    let kind = "CloudyWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: CloudyWidgetProvider()) { entry in
            CloudyWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Cloudy")
        .description("Your notification forecast. Tap to open Cloudy.")
    }
}

@main
struct CloudyWidgetBundle: WidgetBundle {
    var body: some Widget {
        CloudyWidget()
    }
}

#Preview {
    CloudyWidgetEntryView(entry: CloudyWidgetEntry(date: Date(), cloudCount: 3))
        .padding()
}
