import Foundation

extension Incident {
    var accessibilitySummary: String {
        "\(category.title): \(location)"
    }

    var accessibilityDetails: String {
        var parts: [String] = ["Linia \(line)"]
        if !vehicleNumber.isEmpty {
            parts.append("pojazd \(vehicleNumber)")
        }
        parts.append(date.formatted(.relative(presentation: .named, unitsStyle: .wide)))
        parts.append(details)
        return parts.joined(separator: ", ")
    }
}
