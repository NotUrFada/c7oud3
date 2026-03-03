//
//  CloudBadgeView.swift
//  Cloudy
//
//  Fluffy white cloud badge. Size + blur = "angrier" or older notifications.
//

import SwiftUI

struct CloudBadgeView: View {
    let level: CloudLevel
    let shapeVariant: Int  // 1, 2, 3 for different blob shapes
    let delay: Double

    @State private var breathe = false

    private var size: (width: CGFloat, height: CGFloat) {
        switch level {
        case .none: return (0, 0)
        case .s: return (16, 16)
        case .m: return (28, 26)
        case .l: return (45, 40)
        case .xl: return (70, 65)
        }
    }

    private var blur: CGFloat {
        switch level {
        case .none: return 0
        case .s: return 0.5
        case .m: return 1
        case .l: return 2
        case .xl: return 4
        }
    }

    private var opacity: Double {
        switch level {
        case .none: return 0
        case .s: return 0.95
        case .m: return 0.85
        case .l: return 0.78
        case .xl: return 0.68
        }
    }

    private var offset: (x: CGFloat, y: CGFloat) {
        switch level {
        case .none: return (0, 0)
        case .s: return (-2, -2)
        case .m: return (-8, -8)
        case .l: return (-12, -12)
        case .xl: return (-20, -20)
        }
    }

    private var cornerRadii: (a: CGFloat, b: CGFloat, c: CGFloat, d: CGFloat) {
        switch shapeVariant {
        case 1: return (50, 60, 40, 70)
        case 2: return (70, 30, 60, 40)
        default: return (40, 60, 70, 30)
        }
    }

    var body: some View {
        if level != .none && size.width > 0 {
            Ellipse()
                .fill(CloudyTheme.cloudWhite)
                .frame(width: size.width, height: size.height)
                .blur(radius: blur)
                .opacity(opacity)
                .offset(x: offset.x, y: offset.y)
                .shadow(color: CloudyTheme.shadowSoft, radius: 4, x: 0, y: 2)
                .scaleEffect(breathe ? 1.05 : 1.0)
                .offset(y: breathe ? -1 : 0)
                .animation(
                    .easeInOut(duration: 2)
                    .repeatForever(autoreverses: true)
                    .delay(delay),
                    value: breathe
                )
                .onAppear { breathe = true }
        }
    }
}

#Preview {
    ZStack {
        CloudyTheme.backgroundGradient.ignoresSafeArea()
        HStack(spacing: 24) {
            CloudBadgeView(level: .s, shapeVariant: 1, delay: 0)
            CloudBadgeView(level: .m, shapeVariant: 2, delay: 0.5)
            CloudBadgeView(level: .l, shapeVariant: 3, delay: 1)
            CloudBadgeView(level: .xl, shapeVariant: 1, delay: 1.5)
        }
    }
}
