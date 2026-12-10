import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("1. Greeting App") { Exercise1View() }
                NavigationLink("2. Light Switch") { Exercise2View() }
                NavigationLink("3. Counter") { Exercise3View() }
                NavigationLink("4. Favorite Color") { Exercise4View() }
                NavigationLink("5. Password Checker") { Exercise5View() }
                NavigationLink("6. Tip Calculator") { Exercise6View() }
                NavigationLink("7. Coffee Order") { Exercise7View() }
                NavigationLink("8. Login Form") { Exercise8View() }
                NavigationLink("9. Settings Screen") { Exercise9View() }
                NavigationLink("10. Profile Editor") { Exercise10View() }
                NavigationLink("11. Quiz Setup") { Exercise11View() }
            }
            .navigationTitle("SwiftUI Exercises")
        }
    }
}

#Preview {
    ContentView()
}
