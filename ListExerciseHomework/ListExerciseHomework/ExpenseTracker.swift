import SwiftUI
struct Expense: Identifiable {
    let id = UUID()
    var title: String
    var amount: Int
}
struct exercise5: View {
    let expenses = [
        Expense(title: "Groceries", amount: 3200),
        Expense(title: "Electricity", amount: 1450),
        Expense(title: "Internet", amount: 799),
        Expense(title: "Transport", amount: 1100),
        Expense(title: "Dining Out", amount: 2250)
    ]

    var total: Int {
        expenses.reduce(0) { $0 + $1.amount }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(expenses) { expense in
                        HStack {
                            Text(expense.title)
                            Spacer()
                            Text("₹\(expense.amount)")
                                                        }
                    }
                } header: {
                    Label("This Month Expenses", systemImage: "indianrupeesign")
                } footer: {
                    Text("Total: ₹\(total)")
                        .bold()
                }
            }
            .navigationTitle("Expenses")
        }
    }
}

#Preview {
    exercise5()
}

