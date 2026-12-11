import SwiftUI

struct InfoBadge: View {
    let icon: String
    let text: String
    var tint: Color? = nil

    var body: some View {
        HStack(spacing: Theme.Spacing.badge) {
            Image(systemName: icon)
                .foregroundStyle(tint == nil ? Theme.Colors.accent : Theme.Colors.onAccent)
                .accessibilityHidden(true)
            Text(text)
        }
        .font(Theme.Typography.badge)
        .foregroundStyle(tint == nil ? Theme.Colors.textPrimary : Theme.Colors.onAccent)
        .padding(.horizontal, Theme.Spacing.badgeHorizontal)
        .padding(.vertical, Theme.Spacing.badgeVertical)
        .background(tint ?? Theme.Colors.surface, in: Capsule())
    }
}

#Preview {
    VStack(spacing: Theme.Spacing.carousel) {
        InfoBadge(icon: "tram.fill", text: "Linia 23")
        InfoBadge(icon: "nosign", text: "Blokada", tint: IncidentCategory.blockage.color)
    }
    .padding()
    .background(Theme.Colors.screenBackground)
}
