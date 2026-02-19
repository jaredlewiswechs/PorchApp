import SwiftUI

// MARK: - Color Palette
// Golden hour on a front porch. That's the vibe.

enum PorchColor {
    static let cream = Color(red: 1.0, green: 0.973, blue: 0.941)
    static let warm = Color(red: 0.961, green: 0.902, blue: 0.827)
    static let terracotta = Color(red: 0.769, green: 0.439, blue: 0.290)
    static let sage = Color(red: 0.561, green: 0.651, blue: 0.525)
    static let charcoal = Color(red: 0.176, green: 0.161, blue: 0.149)
    static let stone = Color(red: 0.549, green: 0.510, blue: 0.475)
    static let sunlight = Color(red: 0.949, green: 0.788, blue: 0.298)
    static let sky = Color(red: 0.529, green: 0.808, blue: 0.922)
}

// MARK: - Typography

enum PorchTypography {
    static let largeTitle = Font.system(size: 28, weight: .bold, design: .rounded)
    static let title = Font.system(size: 22, weight: .semibold, design: .rounded)
    static let headline = Font.system(size: 17, weight: .semibold, design: .rounded)
    static let body = Font.system(size: 16, weight: .regular, design: .rounded)
    static let caption = Font.system(size: 13, weight: .regular, design: .rounded)
    static let small = Font.system(size: 11, weight: .medium, design: .rounded)
}

// MARK: - Spacing

enum PorchSpacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 24
    static let xxl: CGFloat = 32
}
