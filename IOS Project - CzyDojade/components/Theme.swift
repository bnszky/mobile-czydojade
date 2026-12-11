import SwiftUI

enum Theme {

    // MARK: - Colors

    enum Colors {
        static let accent = Color(
            light: Color(red: 0, green: 0.345, blue: 0.77),
            dark: Color(red: 0.18, green: 0.56, blue: 1)
        )
        static let onAccent = Color.white
        static let accentSoft = accent.opacity(Opacity.accentSoft)

        static let textPrimary = Color.primary
        static let textSecondary = Color(light: Color(white: 0.35), dark: Color(white: 0.7))
        static let decorative = Color(.tertiaryLabel)
        static let error = Color(
            light: Color(red: 0.78, green: 0.16, blue: 0.16),
            dark: Color(red: 1, green: 0.42, blue: 0.4)
        )

        static let surface = Color(.secondarySystemGroupedBackground)
        static let fieldBackground = Color(.tertiarySystemFill)
        static let screenBackground = Color(.systemGroupedBackground)
        static let imagePlaceholder = Color(.secondarySystemFill)
        static let shadow = Color.black

        static let onImage = Color.white
        static let heroOverlay = Color(red: 0.05, green: 0.08, blue: 0.25)
        static let markerRing = Color.white

        static let categoryBreakdown = Color(red: 0.78, green: 0.16, blue: 0.16)
        static let categoryBlockage = Color(red: 0.7, green: 0.36, blue: 0)
        static let categoryDelay = Color(red: 0.48, green: 0.25, blue: 0.77)
        static let categoryInspection = Color(red: 0, green: 0.35, blue: 0.72)
        static let categoryVehicleCondition = Color(red: 0, green: 0.47, blue: 0.42)
        static let categoryOther = Color(red: 0.39, green: 0.39, blue: 0.4)
    }

    // MARK: - Typography

    enum Typography {
        static let heroTitle = Font.system(.largeTitle, design: .rounded, weight: .bold)
        static let heroSubtitle = Font.title3.weight(.medium)
        static let screenTitle = Font.largeTitle.bold()
        static let subtitle = Font.subheadline
        static let sectionTitle = Font.headline
        static let button = Font.headline

        static let cardTitle = Font.headline
        static let cardBody = Font.subheadline
        static let rowTitle = Font.headline
        static let rowBody = Font.subheadline
        static let meta = Font.footnote
        static let metaEmphasis = Font.footnote.weight(.semibold)
        static let caption = Font.caption

        static let badge = Font.caption.weight(.medium)
        static let chip = Font.subheadline.weight(.medium)
        static let chipIcon = Font.caption.weight(.bold)
        static let lineTile = Font.headline
        static let categoryGlyph = Font.subheadline.weight(.semibold)

        static let tabLabel = Font.caption2
        static let tabIcon = Font.title3
        static let tabAddIcon = Font.title2
        static let mapControlIcon = Font.title3.weight(.medium)
        static let toolbarIcon = Font.body.weight(.semibold)
        static let markerIcon = Font.footnote
        static let disclosureIcon = Font.footnote
        static let placeholderIcon = Font.largeTitle
    }

    // MARK: - Dynamic Type limits

    enum TypeSizeLimit {
        static let tabBar = DynamicTypeSize.xxxLarge
        static let mapOverlay = DynamicTypeSize.xxxLarge
        static let carousel = DynamicTypeSize.accessibility3
    }

    // MARK: - Layout

    enum Size {
        static let minTouchTarget: CGFloat = 44
        static let mapControl: CGFloat = 50
        static let tabAdd: CGFloat = 60
        static let tabIcon: CGFloat = 22
        static let cardImageHeight: CGFloat = 200
        static let carouselDetails: CGFloat = 100
        static let formImagePreviewHeight: CGFloat = 200
        static let markerPadding: CGFloat = 8
        static let categoryIcon: CGFloat = 30
        static let toolbarButton: CGFloat = 44
        static let searchField: CGFloat = 44
        static let lineTileMinWidth: CGFloat = 56
        static let lineTileHeight: CGFloat = 44
    }

    enum Ratio {
        static let categoryCorner: CGFloat = 0.25
        static let tabAddOverlap: CGFloat = 0.32
        static let tabAddLift: CGFloat = 0.37
    }

    enum Spacing {
        static let mapControls: CGFloat = 14
        static let mapBottomStack: CGFloat = 14
        static let mapControlsTrailing: CGFloat = 16
        static let tabBarTop: CGFloat = 34
        static let carousel: CGFloat = 12
        static let carouselInset: CGFloat = 20
        static let cardOverlay: CGFloat = 12
        static let cardContent: CGFloat = 14
        static let cardText: CGFloat = 6
        static let cardMeta: CGFloat = 10
        static let badge: CGFloat = 6
        static let badgeHorizontal: CGFloat = 10
        static let badgeVertical: CGFloat = 5
        static let tabItem: CGFloat = 4
        static let tabBarHorizontal: CGFloat = 12
        static let tabBarVertical: CGFloat = 10
        static let tabBarOuter: CGFloat = 20
        static let screenHorizontal: CGFloat = 16
        static let rowContent: CGFloat = 12
        static let rowText: CGFloat = 4
        static let rowMeta: CGFloat = 8
        static let listHeader: CGFloat = 10
        static let chips: CGFloat = 8
        static let chipHorizontal: CGFloat = 12
        static let chipVertical: CGFloat = 6
        static let lineGrid: CGFloat = 8
        static let lineSections: CGFloat = 24
        static let heroText: CGFloat = 12
        static let heroTextHorizontal: CGFloat = 64
        static let heroButtonHorizontal: CGFloat = 24
        static let heroButtonTop: CGFloat = 40
        static let heroButtonBottom: CGFloat = 60
        static let buttonVertical: CGFloat = 6
    }

    enum Insets {
        static let formMedia = EdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0)
    }

    enum Radius {
        static let card: CGFloat = 28
        static let formMedia: CGFloat = 12
        static let lineBadge: CGFloat = 6
        static let lineTile: CGFloat = 10
    }

    enum Border {
        static let selectedMarker: CGFloat = 3
    }

    // MARK: - Effects

    enum Opacity {
        static let accentSoft: Double = 0.12
        static let heroSubtitle: Double = 0.95
        static let heroOverlayTop: Double = 0.55
        static let heroOverlayBottom: Double = 0.8
    }

    enum Shadow {
        static let lightOpacity: Double = 0.2
        static let cardOpacity: Double = 0.18
        static let textOpacity: Double = 0.35
        static let lightRadius: CGFloat = 5
        static let cardRadius: CGFloat = 8
        static let markerRadius: CGFloat = 3
        static let textRadius: CGFloat = 5
        static let y: CGFloat = 3
        static let cardY: CGFloat = 4
    }

    enum Scale {
        static let selectedMarker: CGFloat = 1.2
    }

    enum Motion {
        static let selection = Animation.spring(duration: 0.25)
        static let mapCamera = Animation.easeInOut(duration: 0.5)
    }
}

extension Color {
    init(light: Color, dark: Color) {
        self.init(UIColor { traits in
            traits.userInterfaceStyle == .dark ? UIColor(dark) : UIColor(light)
        })
    }
}
