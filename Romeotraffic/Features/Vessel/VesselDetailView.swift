import SwiftUI

struct VesselDetailView: View {
    let vessel: Vessel

    var body: some View {
        List {
            Section("المعلومات") {
                labeled("الاسم", vessel.name)
                labeled("MMSI", vessel.mmsi)
                labeled("النوع", vessel.vesselType ?? "غير متوفر")
            }

            Section("الموقع") {
                labeled("الإحداثيات", vessel.coordinateText)
                labeled("السرعة", vessel.speedKnots.map { String(format: "%.1f kn", $0) } ?? "غير متوفر")
                labeled("الاتجاه", vessel.courseDegrees.map { String(format: "%.0f°", $0) } ?? "غير متوفر")
                labeled("الرأس", vessel.headingDegrees.map { String(format: "%.0f°", $0) } ?? "غير متوفر")
                labeled("آخر تحديث", vessel.lastUpdate.formatted(date: .abbreviated, time: .shortened))
            }

            Section {
                Label("يجب ألا يُستخدم الموقع كوسيلة ملاحة وحيدة", systemImage: "exclamationmark.triangle")
                    .foregroundStyle(.orange)
            }
        }
        .navigationTitle(vessel.name)
    }

    private func labeled(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title)
            Spacer()
            Text(value).foregroundStyle(.secondary)
        }
    }
}
