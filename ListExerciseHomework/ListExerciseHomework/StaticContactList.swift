//
//  Static Contact List.swift
//  List_exercise(HW)
//
//  Created by Super Charge 1 on 14/10/26.
//
import SwiftUI

struct  exercise1 : View {
    var body: some View {
        Text("Contacts")
            .font(Font.largeTitle.bold())
            List {
                Label("Aditi Tandon", systemImage: "person.fill")
                Label("Aanya Punj", systemImage: "person.fill")
                Label("Tanvi Agrawal", systemImage: "person.fill")
                Label("Divyajot Kaur", systemImage: "person.fill")
                Label("Anugya Tiwari", systemImage: "person.fill")
            }
        
        }
    }
#Preview {
    exercise1()
}

