import SwiftUI

struct LineTile: View {

    let line: TransitLine
    let isSelected: Bool

    var body: some View {
        Text(line.name)
            .font(.headline)
            .foregroundStyle(isSelected ? Theme.Colors.onAccent : Theme.Colors.accent)
            .frame(maxWidth: .infinity)
            .frame(height: Theme.Size.lineTileHeight)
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
