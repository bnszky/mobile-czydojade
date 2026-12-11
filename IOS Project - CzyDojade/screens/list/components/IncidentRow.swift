import SwiftUI

struct IncidentRow: View {

    let incident: Incident

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    private var isLargeText: Bool { dynamicTypeSize.isAccessibilitySize }

    private var adaptiveLayout: AnyLayout {
        isLargeText
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: Theme.Spacing.rowText))
            : AnyLayout(HStackLayout(alignment: .firstTextBaseline, spacing: Theme.Spacing.rowMeta))
    }

    var body: some View {
        HStack(alignment: .top, spacing: Theme.Spacing.rowContent) {
            CategoryIcon(category: incident.category)

            VStack(alignment: .leading, spacing: Theme.Spacing.rowText) {
                header

                Text(incident.details)
                    .font(Theme.Typography.rowBody)
                    .foregroundStyle(Theme.Colors.textSecondary)
                    .lineLimit(isLargeText ? nil : 2)

                meta
            }
        }
        .contentShape(Rectangle())
    }

    private var header: some View {
        HStack(alignment: .firstTextBaseline) {
            adaptiveLayout {
                Text(incident.location)
                    .font(Theme.Typography.rowTitle)
                    .foregroundStyle(Theme.Colors.textPrimary)
                    .lineLimit(isLargeText ? nil : 1)

                if !isLargeText { Spacer() }

                Text(incident.relativeTimeText)
                    .font(Theme.Typography.meta)
                    .foregroundStyle(Theme.Colors.textSecondary)
            }

            Image(systemName: "chevron.right")
                .font(Theme.Typography.disclosureIcon)
                .foregroundStyle(Theme.Colors.decorative)
                .accessibilityHidden(true)
        }
    }

    private var meta: some View {
        adaptiveLayout {
            Label(incident.line, systemImage: incident.vehicleType.systemImage)
                .font(Theme.Typography.metaEmphasis)
                .foregroundStyle(Theme.Colors.accent)
                .padding(.horizontal, Theme.Spacing.badge)
                .padding(.vertical, Theme.Spacing.rowText)
                .background(
                    Theme.Colors.accentSoft,
                    in: RoundedRectangle(cornerRadius: Theme.Radius.lineBadge, style: .continuous)
                )

            if !incident.vehicleNumber.isEmpty {
                Text("Pojazd \(incident.vehicleNumber)")
            }

            Text(incident.category.title)
        }
        .font(Theme.Typography.meta)
        .foregroundStyle(Theme.Colors.textSecondary)
        .lineLimit(isLargeText ? nil : 1)
    }
}

#Preview {
    List {
        ForEach(Incident.makeSamples()) { incident in
            IncidentRow(incident: incident)
        }
    }
}
