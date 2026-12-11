import SwiftUI

struct CategoryIcon: View {
    let category: IncidentCategory

    @ScaledMetric(relativeTo: .subheadline) private var size = Theme.Size.categoryIcon

    var body: some View {
        Image(systemName: category.systemImage)
            .font(Theme.Typography.categoryGlyph)
            .foregroundStyle(Theme.Colors.onAccent)
            .frame(width: size, height: size)
            .background(
                category.color,
                in: RoundedRectangle(cornerRadius: size * Theme.Ratio.categoryCorner, style: .continuous)
            )
            .accessibilityHidden(true)
    }
}

#Preview {
    HStack {
        ForEach(IncidentCategory.allCases) { category in
            CategoryIcon(category: category)
        }
    }
}
