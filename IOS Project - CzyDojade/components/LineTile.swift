import SwiftUI

struct LineTile: View {

    let line: TransitLine
    let isSelected: Bool

    @ScaledMetric(relativeTo: .headline) private var minHeight = Theme.Size.lineTileHeight
    @Environment(\.accessibilityDifferentiateWithoutColor) private var differentiateWithoutColor

    var body: some View {
        HStack(spacing: Theme.Spacing.rowText) {
            if isSelected && differentiateWithoutColor {
                Image(systemName: "checkmark")
                    .accessibilityHidden(true)
            }
            Text(line.name)
        }
        .font(Theme.Typography.lineTile)
        .foregroundStyle(isSelected ? Theme.Colors.onAccent : Theme.Colors.accent)
        .frame(maxWidth: .infinity)
        .frame(minHeight: minHeight)
        .background(
            isSelected ? Theme.Colors.accent : Theme.Colors.accentSoft,
            in: RoundedRectangle(cornerRadius: Theme.Radius.lineTile, style: .continuous)
        )
    }
}

#Preview {
    HStack {
        LineTile(line: TransitLine.trams[0], isSelected: false)
        LineTile(line: TransitLine.buses[0], isSelected: true)
    }
    .padding()
}
