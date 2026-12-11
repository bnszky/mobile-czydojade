import SwiftUI
import MapKit
import Observation

@Observable
final class MapViewModel {

    static let wroclawRegion = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 51.1079, longitude: 17.0385),
        span: MKCoordinateSpan(latitudeDelta: 0.08, longitudeDelta: 0.08)
    )
    static let userFocusSpan = MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
    static let incidentFocusSpan = MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)

    var selectedID: UUID?
    var formMode: IncidentFormMode?

    let location = LocationManager()

    func startCreate() {
        formMode = .create
    }

    func startEdit(_ incident: Incident) {
        formMode = .edit(incident)
    }
}
