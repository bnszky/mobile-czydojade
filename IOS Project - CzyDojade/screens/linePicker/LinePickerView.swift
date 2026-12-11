import SwiftUI

struct LinePickerView: View {

    let isSelected: (TransitLine) -> Bool
    let onSelect: (TransitLine) -> Void
    var closesOnSelect = false

    @Environment(\.dismiss) private var dismiss
    @ScaledMetric(relativeTo: .headline) private var tileMinWidth = Theme.Size.lineTileMinWidth

    private var columns: [GridItem] {
        [GridItem(.adaptive(minimum: tileMinWidth), spacing: Theme.Spacing.lineGrid)]
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Theme.Spacing.lineSections) {
                ForEach(VehicleType.allCases) { vehicleType in
                    section(for: vehicleType)
                }
            }
            .padding(Theme.Spacing.screenHorizontal)
        }
        .background(Theme.Colors.screenBackground)
        .navigationTitle("Linia")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func section(for vehicleType: VehicleType) -> some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.lineGrid) {
            Label(vehicleType.title, systemImage: vehicleType.systemImage)
                .font(Theme.Typography.sectionTitle)
                .foregroundStyle(Theme.Colors.textSecondary)
                .accessibilityAddTraits(.isHeader)

            LazyVGrid(columns: columns, spacing: Theme.Spacing.lineGrid) {
                ForEach(TransitLine.lines(of: vehicleType)) { line in
                    Button {
                        select(line)
                    } label: {
                        LineTile(line: line, isSelected: isSelected(line))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Linia \(line.name)")
                    .accessibilityAddTraits(isSelected(line) ? .isSelected : [])
                }
            }
        }
    }

    private func select(_ line: TransitLine) {
        onSelect(line)
        if closesOnSelect { dismiss() }
    }
}

#Preview {
    NavigationStack {
        LinePickerView(isSelected: { $0.name == "23" }, onSelect: { _ in })
    }
}
