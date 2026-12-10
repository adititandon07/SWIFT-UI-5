import SwiftUI
struct exercise7: View {
    @State private var open = true
    var body: some View {
        NavigationStack {
            List {
                Section {
                    DisclosureGroup("Class Toppers", isExpanded: $open) {
                        Text("Aarav Sharma - 98%")
                        Text("Diya Verma - 96%")
                        Text("Meera Joshi - 95%")
                    }
                } footer: {
                    Text(open ? "Currently: Expanded" : "Currently: Collapsed")
                }
                Section {
                    Button("Expand") {
                        open = true
                    }

                    Button("Collapse") {
                        open = false
                    }
                }
            }
            .navigationTitle("Toppers")
        }
    }
}

#Preview {
    exercise7()
}

