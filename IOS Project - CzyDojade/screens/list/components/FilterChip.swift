import SwiftUI

struct FilterChip: View {

    let title: String
    let onRemove: () -> Void

    var body: some View {
        Button(action: onRemove) {
            HStack(spacing: Theme.Spacing.rowText) {
                Text(title)
                Image(systemName: "xmark")
                    .font(Theme.Typography.chipIcon)
                    .accessibilityHidden(true)
            }
            .font(Theme.Typography.chip)
            .foregroundStyle(Theme.Colors.accent)
            .padding(.horizontal, Theme.Spacing.chipHorizontal)
            .padding(.vertical, Theme.Spacing.chipVertical)
            .background(Theme.Colors.accentSoft, in: Capsule())
            .frame(minHeight: Theme.Size.minTouchTarget)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(title)
        .accessibilityHint("Usuwa filtr")
    }
}

#Preview {
    FilterChip(title: "Ostatnie 24 h", onRemove: {})
}
