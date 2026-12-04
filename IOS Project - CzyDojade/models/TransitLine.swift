import Foundation

enum VehicleType: String, CaseIterable, Identifiable {
    case tram
    case bus

    var id: String { rawValue }

    var title: String {
        switch self {
        case .tram: return "Tramwaje"
        case .bus:  return "Autobusy"
        }
    }

    var systemImage: String {
        switch self {
        case .tram: return "tram.fill"
        case .bus:  return "bus.fill"
        }
    }
}

struct TransitLine: Identifiable, Hashable {
    let name: String
    let vehicleType: VehicleType

    var id: String { name }
}

extension TransitLine {
    private static let tramNumbers = 1...24
    private static let busNumbers = 100...120
    private static let busLetters = ["A", "D", "K", "N"]

    static let trams = tramNumbers.map { TransitLine(name: String($0), vehicleType: .tram) }

    static let buses = busNumbers.map { TransitLine(name: String($0), vehicleType: .bus) }
        + busLetters.map { TransitLine(name: $0, vehicleType: .bus) }

    static let all = trams + buses

    static func orderedNames(_ names: Set<String>) -> [String] {
        all.map(\.name).filter { names.contains($0) }
    }

    static func lines(of vehicleType: VehicleType) -> [TransitLine] {
        switch vehicleType {
        case .tram: return trams
        case .bus:  return buses
        }
    }

    static func vehicleType(forLine name: String) -> VehicleType {
        buses.contains { $0.name == name } ? .bus : .tram
    }
}
