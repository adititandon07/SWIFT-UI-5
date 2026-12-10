import SwiftUI
struct exercise8: View {
    @State private var selectedDay: String? = nil
    var body: some View {
        NavigationStack {
            List {
                ForEach(["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"], id: \.self) { day in
                    DisclosureGroup(day, isExpanded: Binding(
                        get: { selectedDay == day },
                        set: { selectedDay = $0 ? day : nil }
                    )) {
                        Text("Maths - 9:00 AM")
                        Text("Science - 10:00 AM")
                        Text("English - 11:00 AM")
                    }
                }
            }
            .navigationTitle("Timetable")
        }
    }
}
#Preview {
    exercise8()
}

