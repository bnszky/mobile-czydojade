import SwiftUI

struct IncidentFilterView: View {

    @State private var viewModel: IncidentFilterViewModel
    @Environment(\.dismiss) private var dismiss
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    let showsRadius: Bool
    let onApply: (IncidentFilter) -> Void

    init(filter: IncidentFilter, showsRadius: Bool, onApply: @escaping (IncidentFilter) -> Void) {
        _viewModel = State(initialValue: IncidentFilterViewModel(filter: filter))
        self.showsRadius = showsRadius
        self.onApply = onApply
    }

    var body: some View {
        NavigationStack {
            Form {
                categoriesSection
                linesSection
                timeSection
                if showsRadius {
                    radiusSection
                }
            }
            .navigationTitle("Filtry")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Wyczyść") { viewModel.reset() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button {
                        onApply(viewModel.draft)
                        dismiss()
                    } label: {
                        Label("Zastosuj", systemImage: "checkmark")
                    }
                }
            }
        }
    }

    private var categoriesSection: some View {
        Section {
            ForEach(IncidentCategory.allCases) { category in
                Button {
                    viewModel.toggle(category)
                } label: {
                    HStack(spacing: Theme.Spacing.rowContent) {
                        CategoryIcon(category: category)
                        Text(category.title)
                            .foregroundStyle(Theme.Colors.textPrimary)
                        Spacer()
                        if viewModel.isSelected(category) {
                            Image(systemName: "checkmark")
                                .foregroundStyle(Theme.Colors.accent)
                                .accessibilityHidden(true)
                        }
                    }
                }
                .accessibilityAddTraits(viewModel.isSelected(category) ? .isSelected : [])
            }
        } header: {
            Text("Kategorie")
        } footer: {
            Text(viewModel.categoriesFooter)
        }
    }

    private var linesSection: some View {
        Section {
            NavigationLink {
                LinePickerView(
                    isSelected: { viewModel.isSelected($0) },
                    onSelect: { viewModel.toggle($0) }
                )
            } label: {
                LabeledContent("Linie", value: viewModel.linesSummary)
                    .lineLimit(1)
            }
        }
    }

    private var timeSection: some View {
        Section("Kiedy") {
            timeRangePicker

            if viewModel.draft.timeRange == .custom {
                DatePicker("Od", selection: $viewModel.draft.customStart, displayedComponents: .date)
                DatePicker("Do", selection: $viewModel.draft.customEnd, in: viewModel.draft.customStart..., displayedComponents: .date)
            }
        }
    }

    @ViewBuilder
    private var timeRangePicker: some View {
        if dynamicTypeSize.isAccessibilitySize {
            Picker("Kiedy", selection: $viewModel.draft.timeRange) {
                ForEach(IncidentTimeRange.allCases) { range in
                    Text(range.chipTitle).tag(Optional(range))
                }
            }
            .pickerStyle(.inline)
            .labelsHidden()
        } else {
            Picker("Kiedy", selection: $viewModel.draft.timeRange) {
                ForEach(IncidentTimeRange.allCases) { range in
                    Text(range.title).tag(Optional(range))
                }
            }
            .pickerStyle(.segmented)
        }
    }

    private var radiusSection: some View {
        Section("Promień") {
            LabeledContent("Odległość") {
                Text(viewModel.radiusText)
                    .foregroundStyle(Theme.Colors.accent)
            }

            VStack(spacing: Theme.Spacing.rowText) {
                Slider(
                    value: $viewModel.draft.radius,
                    in: IncidentFilter.radiusRange,
                    step: IncidentFilter.radiusStep
                )
                .accessibilityLabel("Promień")
                .accessibilityValue(viewModel.radiusText)
                HStack {
                    Text(viewModel.minRadiusText)
                    Spacer()
                    Text(viewModel.maxRadiusText)
                }
                .font(Theme.Typography.caption)
                .foregroundStyle(Theme.Colors.textSecondary)
                .accessibilityHidden(true)
            }
        }
    }
}

#Preview {
    IncidentFilterView(filter: IncidentFilter(), showsRadius: true, onApply: { _ in })
}
