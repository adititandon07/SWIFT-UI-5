//
//  notelistview.swift
//  NoteApp
//
//  Created by Super Charge 1 on 29/10/26.
//
import SwiftUI

struct NoteListView: View {
    var notes = Note.sampleNotes
    var body: some View {
        NavigationStack {
            List{
                ForEach(notes) { note in
                    NavigationLink {
                        NoteDetailView(note: note)
                    }
                    label: {
                        NoteRowView(note: note)
                    }
                    
                }
            }
            .navigationTitle("My notes")
        }
    }
}
#Preview {
    NoteListView()
}
