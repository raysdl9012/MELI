import SwiftUI
import UIKit

// MARK: - Colors
extension Color {
    init(lightHex: String, darkHex: String) {
        self.init(UIColor { trait in
            trait.userInterfaceStyle == .dark ? UIColor(hex: darkHex) : UIColor(hex: lightHex)
        })
    }
    
    static let appSurface = Color(lightHex: "fcf8fb", darkHex: "1b1b1d")
    static let appSurfaceContainerLow = Color(lightHex: "f6f3f5", darkHex: "2a2a2c")
    static let appSurfaceContainerLowest = Color(lightHex: "ffffff", darkHex: "2f2f31")
    static let appPrimary = Color(lightHex: "0058bc", darkHex: "7ab3ff")
    static let appPrimaryContainer = Color(lightHex: "0070eb", darkHex: "004494")
    static let appOnBackground = Color(lightHex: "1b1b1d", darkHex: "e5e5e7")
    static let appOnSurfaceVariant = Color(lightHex: "414755", darkHex: "9a9aac")
    static let appOnPrimary = Color(lightHex: "ffffff", darkHex: "ffffff")
    static let appSecondaryContainer = Color(lightHex: "e8eaf6", darkHex: "2d2f4a")
    static let appOnSecondaryContainer = Color(lightHex: "1a1c3a", darkHex: "c5c7f0")
    static let appTertiary = Color(lightHex: "9e3d00", darkHex: "ffb68a")
}

extension UIColor {
    convenience init(hex: String) {
        let hexStr = hex.trimmingCharacters(in: .alphanumerics.inverted).replacingOccurrences(of: "#", with: "")
        var int: UInt64 = 0
        Scanner(string: hexStr).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hexStr.count {
        case 3: (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default: (a, r, g, b) = (255, 1, 1, 1)
        }
        self.init(red: CGFloat(r) / 255, green: CGFloat(g) / 255, blue: CGFloat(b) / 255, alpha: CGFloat(a) / 255)
    }
}

// MARK: - Typography
extension Font {
    // Nota: Como fallback a Inter, utilizamos .system con los pesos y tamaños exactos definidos.
    static let appDisplayMd = Font.system(size: 44, weight: .bold, design: .default)
    static let appHeadlineSm = Font.system(size: 24, weight: .bold, design: .default)
    static let appTitleMd = Font.system(size: 17, weight: .semibold, design: .default)
    static let appPriceLg = Font.system(size: 20, weight: .bold, design: .default)
    static let appPriceHero = Font.system(size: 28, weight: .bold, design: .default)
    static let appBodyMd = Font.system(size: 15, weight: .regular, design: .default)
    static let appBodySm = Font.system(size: 14, weight: .regular, design: .default)
    static let appLabelMd = Font.system(size: 12, weight: .semibold, design: .default)
    static let appLabelSm = Font.system(size: 11, weight: .semibold, design: .default)
}

// MARK: - Spacing & Radius
struct AppDesign {
    static let space1: CGFloat = 4
    static let space2: CGFloat = 8
    static let space3: CGFloat = 12
    static let space4: CGFloat = 16
    static let space5: CGFloat = 20
    static let space6: CGFloat = 24
    static let space8: CGFloat = 32
    static let space10: CGFloat = 40
    
    static let radiusSm: CGFloat = 8
    static let radiusMd: CGFloat = 12
    static let radiusLg: CGFloat = 16
    static let radiusXl: CGFloat = 24
}
