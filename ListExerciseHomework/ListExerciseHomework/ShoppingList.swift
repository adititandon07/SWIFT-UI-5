import SwiftUI
struct exercise4: View {
    let fruits = ["Apple", "Banana", "Mango"]
    let vegetables = ["Lady Finger", "Potato", "Onion"]
    let dairy = ["Milk", "Paneer", "Curd"]
    var body: some View {
        NavigationStack {
            List {
                Section("Fruits") {
                    ForEach(fruits, id: \.self) { item in
                        Text(item)
                    }
                }
                Section("Vegetables") {
                    ForEach(vegetables, id: \.self) { item in
                        Text(item)
                    }
                }
                Section("Dairy") {
                    ForEach(dairy, id: \.self) { item in
                        Text(item)
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Shopping List")
        }
    }
}
#Preview {
    exercise4()
}

