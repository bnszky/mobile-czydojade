import Foundation
import Observation

@Observable
final class IncidentFilterViewModel {

    var draft: IncidentFilter

    init(filter: IncidentFilter) {
        draft = filter
    }

    func isSelected(_ category: IncidentCategory) -> Bool {
        draft.categories.contains(category)
    }

    func toggle(_ category: IncidentCategory) {
        if isSelected(category) {
            draft.categories.remove(category)
        } else {
            draft.categories.insert(category)
        }
    }

    func isSelected(_ line: TransitLine) -> Bool {
        draft.lines.contains(line.name)
    }

    func toggle(_ line: TransitLine) {
        if isSelected(line) {
            draft.lines.remove(line.name)
        } else {
            draft.lines.insert(line.name)
        }
    }

    func reset() {
        draft = IncidentFilter()
    }

    var categoriesFooter: String {
        "Wybrano \(draft.categories.count) z \(IncidentCategory.allCases.count) kategorii."
    }

    var linesSummary: String {
        draft.lines.isEmpty ? "Wszystkie" : TransitLine.orderedNames(draft.lines).joined(separator: ", ")
    }

    var radiusText: String {
        IncidentFilter.distanceText(draft.radius)
    }

    var minRadiusText: String {
        IncidentFilter.distanceText(IncidentFilter.radiusRange.lowerBound)
    }

    var maxRadiusText: String {
        IncidentFilter.distanceText(IncidentFilter.radiusRange.upperBound)
    }
}
