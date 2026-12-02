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
                            .foregroundStyle(.white)
                            .padding(9)
                            .background(Color.blue.gradient)
                            .clipShape(Circle())
                            .shadow(radius: 3)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .mapStyle(.hybrid)
        .mapControls {
            MapCompass()
            MapScaleView()
            MapPitchToggle()
        }
        .ignoresSafeArea(edges: .bottom)
    }
}
