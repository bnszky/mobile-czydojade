import SwiftUI

struct IncidentMarker: View {

    let category: IncidentCategory
    let isSelected: Bool
    let onTap: () -> Void

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        Button(action: onTap) {
            Image(systemName: category.systemImage)
                .font(Theme.Typography.markerIcon)
                .foregroundStyle(Theme.Colors.onAccent)
                .padding(Theme.Size.markerPadding)
                .background(category.color, in: Circle())
                .overlay(
                    Circle().stroke(
                        Theme.Colors.markerRing,
                        lineWidth: isSelected ? Theme.Border.selectedMarker : 0
                    )
                )
                .scaleEffect(isSelected ? Theme.Scale.selectedMarker : 1)
                .shadow(radius: Theme.Shadow.markerRadius)
                .animation(reduceMotion ? nil : Theme.Motion.selection, value: isSelected)
                .frame(minWidth: Theme.Size.minTouchTarget, minHeight: Theme.Size.minTouchTarget)
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .dynamicTypeSize(...Theme.TypeSizeLimit.mapOverlay)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
        .accessibilityHint("Pokazuje szczegóły zgłoszenia w karuzeli")
    }
}
