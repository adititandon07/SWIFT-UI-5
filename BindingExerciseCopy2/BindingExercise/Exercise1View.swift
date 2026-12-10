import SwiftUI

struct Exercise1View: View {
    @State var firstName = ""
    @State var lastName = ""

    var body: some View {
        VStack(spacing: 16) {
            TextField("First name", text: $firstName)
                .textFieldStyle(.roundedBorder)

            TextField("Last name", text: $lastName)
                .textFieldStyle(.roundedBorder)

            if !firstName.isEmpty && !lastName.isEmpty {
                Text("Welcome, \(firstName) \(lastName)!")
            }
        }
        .padding()
        .navigationTitle("Greeting App")
    }
}

#Preview {
    NavigationStack { Exercise1View() }
}
