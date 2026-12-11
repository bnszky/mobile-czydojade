import SwiftUI

struct IncidentCarousel: View {

    let incidents: [Incident]
    @Binding var selectedID: Incident.ID?
    let onEdit: (Incident) -> Void

    @ScaledMetric(relativeTo: .body) private var detailsHeight = Theme.Size.carouselDetails

    var body: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: Theme.Spacing.carousel) {
                ForEach(incidents) { incident in
                    cardButton(for: incident)
                }
            }
            .scrollTargetLayout()
        }
        .contentMargins(.horizontal, Theme.Spacing.carouselInset, for: .scrollContent)
        .scrollTargetBehavior(.viewAligned)
        .scrollPosition(id: $selectedID)
        .scrollIndicators(.hidden)
        .frame(height: Theme.Size.cardImageHeight + detailsHeight)
        .dynamicTypeSize(...Theme.TypeSizeLimit.carousel)
    }

    private func cardButton(for incident: Incident) -> some View {
        let isSelected = selectedID == incident.id

        return Button {
            onEdit(incident)
        } label: {
            IncidentCard(incident: incident)
        }
        .buttonStyle(.plain)
        .containerRelativeFrame(.horizontal) { length, _ in
            length - 2 * Theme.Spacing.carouselInset
        }
        .id(incident.id)
        .accessibilityLabel(incident.accessibilitySummary)
        .accessibilityValue(incident.accessibilityDetails)
        .accessibilityHint("Otwiera edycję zgłoszenia")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
