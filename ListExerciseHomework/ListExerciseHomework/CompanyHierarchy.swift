//
//  Company Hierarchy.swift
//  List_exercise(HW)
//
//  Created by Super Charge 1 on 15/10/26.
//
import SwiftUI
struct Employee: Identifiable {
    let id = UUID()
    var name: String
    var icon: String
    var children: [Employee]?
}

struct exercise9: View {
    let company = Employee(
        name: "Rohan Mehta (CEO)",
        icon: "crown.fill",
        children: [
            Employee(name: "Priya Nair (Manager)", icon: "person.2.fill", children: [
                Employee(name: "Aman Kapoor", icon: "person.fill", children: nil),
                Employee(name: "Kiran Das", icon: "person.fill", children: nil)
            ]),
            Employee(name: "Sanjay Rao (Manager)", icon: "person.2.fill", children: nil),
            Employee(name: "Neha Iyer (Manager)", icon: "person.2.fill", children: nil)
        ]
    )

    var body: some View {
        NavigationStack {
            List {
                Section("Organisation Chart") {
                    OutlineGroup([company], children: \.children) { employee in
                        Label(employee.name, systemImage: employee.icon)
                    }
                }
            }
            .navigationTitle("Company")
        }
    }
}
#Preview {
    exercise9()
}

