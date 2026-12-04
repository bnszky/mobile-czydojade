import SwiftUI

struct MapControlButtons: View {

    let showsSatellite: Bool
    let onLocate: () -> Void
    let onToggleLayers: () -> Void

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
    }

    private func circleButton(systemName: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: Theme.FontSize.mapControlIcon, weight: .medium))
                .foregroundStyle(.blue)
                .frame(width: Theme.Size.mapControl, height: Theme.Size.mapControl)
                .background(.white, in: Circle())
                .shadow(
                    color: .black.opacity(Theme.Shadow.lightOpacity),
                    radius: Theme.Shadow.lightRadius,
                    x: 0,
                    y: Theme.Shadow.y
                )
        }
    }
}
