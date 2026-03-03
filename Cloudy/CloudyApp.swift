//
//  CloudyApp.swift
//  Cloudy
//
//  Notification-Cloud: Replace anxiety-inducing red badges with soft white clouds.
//  iOS app — "Your phone doesn't scream. It just gets a little cloudy."
//

import SwiftUI

@main
struct CloudyApp: App {
    @StateObject private var viewModel = CloudyViewModel()

    var body: some Scene {
        WindowGroup {
            CloudyMainView(viewModel: viewModel)
                .onOpenURL { url in
                    if let appName = URLSchemeHandler.handle(url: url) {
                        viewModel.clearCloud(byName: appName)
                    }
                }
        }
    }
}

// MARK: - Main screen (header, weather card, app grid, control panel)
struct CloudyMainView: View {
    @ObservedObject var viewModel: CloudyViewModel
    @State private var panelExpanded = false

    private var apps: [AppItem] { viewModel.apps }
    private var cloudCount: Int { viewModel.cloudCount }
    private var statusText: String {
        cloudCount == 0 ? "Clear Skies" : (cloudCount > 4 ? "Mostly Cloudy" : "Partly Cloudy")
    }
    private var descriptionText: String {
        cloudCount == 0
            ? "No red bubbles. No anxiety.\nJust a calm, clear screen."
            : "High accumulation in the social sector.\nVisibility is low — tap an app to clear."
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            CloudyTheme.backgroundGradient.ignoresSafeArea()
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    header
                    weatherCard
                    appGrid
                    Color.clear.frame(height: 120)
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)
            }
            controlPanel
        }
        .preferredColorScheme(.light)
    }

    private var header: some View {
        VStack(spacing: 6) {
            Text("Cloudy")
                .font(.system(size: 34, weight: .heavy))
                .foregroundStyle(.white)
                .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 2)
            Text("Your phone doesn't scream. It just gets a little cloudy.")
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(.white.opacity(0.9))
                .multilineTextAlignment(.center)
        }
        .padding(.bottom, 20)
    }

    private var weatherCard: some View {
        VStack(spacing: 8) {
            Text(statusText)
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(.white)
            Text(descriptionText)
                .font(.system(size: 14))
                .foregroundStyle(.white.opacity(0.85))
                .multilineTextAlignment(.center)
        }
        .padding(24)
        .frame(maxWidth: .infinity)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 24))
        .overlay(RoundedRectangle(cornerRadius: 24).stroke(CloudyTheme.glassBorder, lineWidth: 1))
        .shadow(color: CloudyTheme.shadowSoft, radius: 10, x: 0, y: 4)
        .padding(.bottom, 24)
    }

    private var appGrid: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 4), spacing: 28) {
            ForEach(apps) { item in
                AppIconButton(item: item) {
                    withAnimation(.easeOut(duration: 0.4)) { viewModel.clearCloud(for: item.id) }
                }
            }
        }
    }

    private var controlPanel: some View {
        VStack(spacing: 0) {
            if panelExpanded {
                VStack(spacing: 20) {
                    RoundedRectangle(cornerRadius: 2)
                        .fill(CloudyTheme.textLight.opacity(0.5))
                        .frame(width: 40, height: 4)
                    Text("Cloud Density").font(.system(size: 15, weight: .bold)).foregroundStyle(CloudyTheme.textMain)
                    Slider(value: .constant(0.3), in: 0...1)
                    Text("Haze Blur").font(.system(size: 15, weight: .bold)).foregroundStyle(CloudyTheme.textMain)
                    Slider(value: .constant(0.8), in: 0...1)
                    Text("\"Your sky is clearing up nicely today.\"").font(.system(size: 13)).foregroundStyle(CloudyTheme.textLight).padding(.top, 8)
                }
                .padding(24)
                .frame(maxWidth: .infinity)
                .background(.white, in: RoundedRectangle(cornerRadius: 30, style: .continuous))
                .shadow(color: .black.opacity(0.06), radius: 20, x: 0, y: -4)
            }
            Button {
                withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) { panelExpanded.toggle() }
            } label: {
                RoundedRectangle(cornerRadius: 2)
                    .fill(CloudyTheme.textLight.opacity(0.5))
                    .frame(width: 40, height: 4)
                    .padding(.vertical, 12)
            }
            .buttonStyle(.plain)
        }
        .background(Rectangle().fill(.ultraThinMaterial).ignoresSafeArea(edges: .bottom))
    }
}

// MARK: - App icon with cloud badge
struct AppIconButton: View {
    let item: AppItem
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 8) {
                ZStack(alignment: .topTrailing) {
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color.white.opacity(0.3))
                        .frame(width: 60, height: 60)
                        .overlay(
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color(hex: item.iconColor))
                                .frame(width: 24, height: 24)
                        )
                        .shadow(color: .black.opacity(0.03), radius: 4, x: 0, y: 2)
                    if item.cloudLevel == .l || item.cloudLevel == .xl {
                        CloudBadgeView(level: item.cloudLevel, shapeVariant: 1, delay: 0.5)
                        CloudBadgeView(level: item.cloudLevel == .xl ? .m : .s, shapeVariant: 2, delay: 1)
                            .offset(x: 10, y: -10)
                    } else if item.cloudLevel != .none {
                        CloudBadgeView(level: item.cloudLevel, shapeVariant: (item.name.hashValue % 3) + 1, delay: Double(item.name.hashValue % 3) * 0.5)
                    }
                }
                .frame(width: 60, height: 60)
                Text(item.name)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.9))
                    .lineLimit(1)
            }
            .buttonStyle(.plain)
        }
        .buttonStyle(ScaleBtnStyle())
    }
}

struct ScaleBtnStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.92 : 1)
            .animation(.easeInOut(duration: 0.2), value: configuration.isPressed)
    }
}
