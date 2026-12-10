import SwiftUI
struct Exercise8View: View {
    @State private var username = ""
    @State private var password = ""

    @FocusState private var userFocus: Bool
    @FocusState private var passFocus: Bool

    var body: some View {
        VStack(spacing: 20) {
            Text("Login")
                .font(.title)
                .bold()

            TextField("Username", text: $username)
                .textFieldStyle(.roundedBorder)
                .focused($userFocus)

            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)
                .focused($passFocus)
                .submitLabel(.done)
                .onSubmit {
                    print("Login")
                }

            Button("Log in") {
                print("Login")
            }
            .disabled(username.isEmpty || password.isEmpty)
        }
        .padding()
    }
}

#Preview {
    Exercise8View()
}

