//
//  Library Directory.swift
//  List_exercise(HW)
//
//  Created by Super Charge 1 on 15/10/26.
//
import SwiftUI
struct Shelf: Identifiable {
    let id = UUID()
    var name: String
    var children: [Shelf]?
}

struct exercise10: View {
    @State private var showCategories = true
    let books = ["Swift in Depth", "Clean Code", "Algorithms"]
    let floors = [
        Shelf(name: "Floor 1", children: [
            Shelf(name: "Shelf A", children: nil),
            Shelf(name: "Shelf B", children: nil)
        ]),
        Shelf(name: "Floor 2", children: nil)
    ]
    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(books, id: \.self) { book in
                        Label(book, systemImage: "book.fill")
                    }
                } header: {
                    Text("Books")
                } footer: {
                    Text("\(books.count) books in the library")
                }

                Section("Browse") {
                    DisclosureGroup("Categories", isExpanded: $showCategories) {
                        Text("Programming")
                        Text("Mathematics")
                        Text("Design")
                    }
                }

                Section("Library Layout") {
                    OutlineGroup(floors, children: \.children) { item in
                        Text(item.name)
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Library")
            .toolbar {
                Button(showCategories ? "Collapse" : "Expand") {
                    showCategories.toggle()
                }
            }
        }
    }
}
#Preview {
    exercise10()
}
