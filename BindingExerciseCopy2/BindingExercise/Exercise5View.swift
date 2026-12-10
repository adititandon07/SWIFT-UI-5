import SwiftUI

struct Exercise5View: View {
    @State var password = ""
    @State var showPassword = false

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            if showPassword {
                TextField("Password", text: $password)
                    .textFieldStyle(.roundedBorder)
            } else {
                SecureField("Password", text: $password)
                    .textFieldStyle(.roundedBorder)
            }

            Toggle("Show password", isOn: $showPassword)

            Text(password.count >= 8 ? "✓ At least 8 characters" : "✗ At least 8 characters")
            Text(password.contains(where: { $0.isNumber }) ? "✓ Contains a number" : "✗ Contains a number")
            Text(password.contains(where: { $0.isUppercase }) ? "✓ Contains uppercase" : "✗ Contains uppercase")
        }
        .padding()
        .navigationTitle("Password Checker")
    }
}

#Preview {
    NavigationStack { Exercise5View() }
}
