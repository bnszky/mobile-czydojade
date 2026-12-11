import SwiftUI

struct IncidentCard: View {

    let incident: Incident

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            imageHeader
            detailsSection
        }
        .background(Theme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous))
        .shadow(
            color: Theme.Colors.shadow.opacity(Theme.Shadow.cardOpacity),
            radius: Theme.Shadow.cardRadius,
            x: 0,
            y: Theme.Shadow.cardY
        )
    }

    private var imageHeader: some View {
        IncidentPhoto(incident: incident)
            .frame(height: Theme.Size.cardImageHeight)
            .overlay(alignment: .topTrailing) {
                InfoBadge(icon: incident.vehicleType.systemImage, text: incident.vehicleLabel)
                    .padding(Theme.Spacing.cardOverlay)
            }
    }

    private var detailsSection: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.cardText) {
            Text(incident.location)
                .font(Theme.Typography.cardTitle)
                .foregroundStyle(Theme.Colors.textPrimary)

            Text(incident.details)
                .font(Theme.Typography.cardBody)
                .foregroundStyle(Theme.Colors.textSecondary)
                .lineLimit(2)

            HStack(spacing: Theme.Spacing.cardMeta) {
                Text(incident.timeText)
                    .font(Theme.Typography.cardBody)
                    .foregroundStyle(Theme.Colors.textSecondary)

                InfoBadge(
                    icon: incident.category.systemImage,
                    text: incident.category.title,
                    tint: incident.category.color
                )
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Theme.Spacing.cardContent)
    }
}

#Preview {
    IncidentCard(incident: Incident.makeSamples()[0])
        .padding()
}
