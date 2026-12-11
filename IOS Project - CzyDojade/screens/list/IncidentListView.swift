import SwiftUI
import CoreLocation

struct IncidentListView: View {

    @Bindable var viewModel: IncidentListViewModel
    let incidents: [Incident]
    let userLocation: CLLocation?
    let onSelect: (Incident) -> Void

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    private var scrollsHeader: Bool { dynamicTypeSize.isAccessibilitySize }

    var body: some View {
        let sections = viewModel.sections(from: incidents, userLocation: userLocation)

        VStack(alignment: .leading, spacing: 0) {
            if !scrollsHeader {
                header
            }

            if sections.isEmpty && !scrollsHeader {
                emptyState
            } else {
                list(sections)
            }
        }
        .background(Theme.Colors.screenBackground)
        .task(id: userLocation) {
            await viewModel.updateLocationName(for: userLocation)
        }
        .sheet(isPresented: $viewModel.isFilterSheetPresented) {
            IncidentFilterView(filter: viewModel.filter, showsRadius: userLocation != nil) {
                viewModel.filter = $0
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.listHeader) {
            HStack {
                Spacer()
                filterButton
            }

            VStack(alignment: .leading, spacing: Theme.Spacing.rowText) {
                Text("Zgłoszenia")
                    .font(Theme.Typography.screenTitle)
                    .accessibilityAddTraits(.isHeader)
                Text(viewModel.subtitle)
                    .font(Theme.Typography.subtitle)
                    .foregroundStyle(Theme.Colors.textSecondary)
            }

            SearchField(placeholder: "Adres, linia lub numer pojazdu", text: $viewModel.searchText)

            if !viewModel.activeFilters.isEmpty {
                activeFiltersRow
            }
        }
        .padding(.horizontal, scrollsHeader ? 0 : Theme.Spacing.screenHorizontal)
    }

    private var filterButton: some View {
        Button {
            viewModel.isFilterSheetPresented = true
        } label: {
            Image(systemName: "line.3.horizontal.decrease")
                .font(Theme.Typography.toolbarIcon)
                .foregroundStyle(Theme.Colors.accent)
                .padding(Theme.Spacing.iconButton)
                .frame(minWidth: Theme.Size.minTouchTarget, minHeight: Theme.Size.minTouchTarget)
                .background(Theme.Colors.surface, in: Circle())
                .dynamicTypeSize(...Theme.TypeSizeLimit.overlay)
        }
        .buttonStyle(.plain)
        .accessibilityShowsLargeContentViewer()
        .accessibilityLabel("Filtry")
        .accessibilityValue(
            viewModel.activeFilters.isEmpty
                ? "Brak aktywnych"
                : "Aktywne: \(viewModel.activeFilters.count)"
        )
        .accessibilityHint("Otwiera ustawienia filtrów")
    }

    private var activeFiltersRow: some View {
        ScrollView(.horizontal) {
            HStack(spacing: Theme.Spacing.chips) {
                ForEach(viewModel.activeFilters) { activeFilter in
                    FilterChip(title: viewModel.title(for: activeFilter)) {
                        viewModel.clear(activeFilter)
                    }
                }
            }
        }
        .scrollIndicators(.hidden)
    }

    private func list(_ sections: [IncidentDaySection]) -> some View {
        List {
            if scrollsHeader {
                header
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
            }
            if sections.isEmpty {
                emptyState
                    .listRowBackground(Color.clear)
            }
            ForEach(sections) { section in
                Section(section.title) {
                    ForEach(section.incidents) { incident in
                        Button {
                            onSelect(incident)
                        } label: {
                            IncidentRow(incident: incident)
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel(incident.accessibilitySummary)
                        .accessibilityValue(incident.accessibilityDetails)
                        .accessibilityHint("Otwiera edycję zgłoszenia")
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .scrollDismissesKeyboard(.immediately)
    }

    @ViewBuilder
    private var emptyState: some View {
        if incidents.isEmpty {
            noIncidentsState
        } else {
            noResultsState
        }
    }

    private var noIncidentsState: some View {
        ContentUnavailableView(
            "Brak zgłoszeń",
            systemImage: "tray",
            description: Text("Dodaj pierwsze zgłoszenie przyciskiem +.")
        )
    }

    private var noResultsState: some View {
        ContentUnavailableView(
            "Brak pasujących zgłoszeń",
            systemImage: "line.3.horizontal.decrease.circle",
            description: Text("Zmień wyszukiwanie lub filtry.")
        )
    }
}

#Preview("Lista") {
    IncidentListView(
        viewModel: IncidentListViewModel(),
        incidents: Incident.makeSamples(),
        userLocation: nil,
        onSelect: { _ in }
    )
}

#Preview("Pusta") {
    IncidentListView(
        viewModel: IncidentListViewModel(),
        incidents: [],
        userLocation: nil,
        onSelect: { _ in }
    )
}
