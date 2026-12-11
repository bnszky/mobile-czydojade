import SwiftUI

struct SearchField: View {

    let placeholder: String
    var compactPlaceholder = "Szukaj"
    @Binding var text: String

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    private var visiblePlaceholder: String {
        dynamicTypeSize.isAccessibilitySize ? compactPlaceholder : placeholder
    }

    var body: some View {
        HStack(spacing: Theme.Spacing.rowMeta) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(Theme.Colors.textSecondary)
                .accessibilityHidden(true)

            TextField(visiblePlaceholder, text: $text)
                .accessibilityLabel(placeholder)
                .autocorrectionDisabled()
                .submitLabel(.search)
                .padding(.vertical, Theme.Spacing.fieldVertical)

            if !text.isEmpty {
                Button {
                    text = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(Theme.Colors.textSecondary)
                        .frame(minWidth: Theme.Size.minTouchTarget, minHeight: Theme.Size.minTouchTarget)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Wyczyść wyszukiwanie")
            }
        }
        .padding(.horizontal, Theme.Spacing.chipHorizontal)
        .frame(minHeight: Theme.Size.minTouchTarget)
        .background(Theme.Colors.fieldBackground, in: Capsule())
    }
}

#Preview {
    @Previewable @State var text = ""
    SearchField(placeholder: "Adres, linia lub numer pojazdu", text: $text)
        .padding()
}
