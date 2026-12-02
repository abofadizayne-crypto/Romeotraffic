import SwiftUI
import MapKit

struct MapView: View {
    let vessels: [Vessel]
    let onSelect: (Vessel) -> Void
    @State private var position = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 36.8065, longitude: 10.1815),
            span: MKCoordinateSpan(latitudeDelta: 18, longitudeDelta: 18)
        )
    )

    var body: some View {
        Map(position: $position) {
            ForEach(vessels) { vessel in
                Annotation(vessel.name, coordinate: CLLocationCoordinate2D(latitude: vessel.latitude, longitude: vessel.longitude)) {
                    Button {
                        onSelect(vessel)
                    } label: {
                        Image(systemName: "sailboat.fill")
                            .font(.title3)
                            .padding(8)
                            .background(.ultraThickMaterial)
                            .clipShape(Circle())
                    }
                }
            }
            UserAnnotation()
        }
        .mapStyle(.hybrid)
        .mapControls {
            MapCompass()
            MapScaleView()
            MapPitchToggle()
            MapUserLocationButton()
        }
    }
}
