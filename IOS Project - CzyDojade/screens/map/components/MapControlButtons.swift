import SwiftUI

struct MapControlButtons: View {

    let showsSatellite: Bool
    let onLocate: () -> Void
    let onToggleLayers: () -> Void

    @ScaledMetric(relativeTo: .title3) private var buttonSize = Theme.Size.mapControl

    var body: some View {
        VStack(spacing: Theme.Spacing.mapControls) {
            circleButton(systemName: "location.fill", action: onLocate)
                .accessibilityLabel("Moja lokalizacja")
                .accessibilityHint("Przesuwa mapę na Twoją pozycję")
            circleButton(systemName: "square.2.layers.3d", action: onToggleLayers)
                .accessibilityLabel("Widok mapy")
                .accessibilityValue(showsSatellite ? "Satelitarny" : "Standardowy")
                .accessibilityHint("Przełącza między widokiem standardowym a satelitarnym")
        }
        .dynamicTypeSize(...Theme.TypeSizeLimit.mapOverlay)
    }

    private func circleButton(systemName: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(Theme.Typography.mapControlIcon)
                .foregroundStyle(Theme.Colors.accent)
                .frame(width: buttonSize, height: buttonSize)
                .background(Theme.Colors.surface, in: Circle())
                .shadow(
                    color: Theme.Colors.shadow.opacity(Theme.Shadow.lightOpacity),
                    radius: Theme.Shadow.lightRadius,
                    x: 0,
                    y: Theme.Shadow.y
                )
        }
        .accessibilityShowsLargeContentViewer()
    }
}
