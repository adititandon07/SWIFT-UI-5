//
//  notedetailview.swift
//  NoteApp
//
//  Created by Super Charge 1 on 29/10/26.
//

import SwiftUI

struct NoteDetailView: View {
    var note: Note
    var body: some View {
        List {
            Section{
                Text(note.subtitle)
                    .font(.title)
                Text(note.description)
                    .font(.title3)
                    .multilineTextAlignment(.leading)
            }
            .listRowSeparator(.hidden)
        }
        .navigationTitle(note.title)
    }
}
