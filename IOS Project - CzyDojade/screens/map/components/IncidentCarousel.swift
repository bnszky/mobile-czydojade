import SwiftUI

struct IncidentCarousel: View {

    let incidents: [Incident]
    @Binding var selectedID: Incident.ID?
    let onEdit: (Incident) -> Void

    var body: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: Theme.Spacing.carousel) {
                ForEach(incidents) { incident in
                    cardButton(for: incident)
                }
            }
            .scrollTargetLayout()
        }
        .contentMargins(.horizontal, 20, for: .scrollContent)
        .scrollTargetBehavior(.viewAligned)
        .scrollPosition(id: $selectedID)
        .scrollIndicators(.hidden)
        .frame(height: 300)
    }

    private func cardButton(for incident: Incident) -> some View {
        let isSelected: Bool = selectedID == incident.id
        let traits: AccessibilityTraits = isSelected ? .isSelected : []

        return Button {
            onEdit(incident)
        } label: {
            IncidentCard(incident: incident)
        }
        .buttonStyle(.plain)
        .containerRelativeFrame(.horizontal) { length, _ in length - 40 }
        .id(incident.id)
        .accessibilityLabel(incident.accessibilitySummary)
        .accessibilityValue(incident.accessibilityDetails)
        .accessibilityHint("Otwiera edycję zgłoszenia")
    }
}
