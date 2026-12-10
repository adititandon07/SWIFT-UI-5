//
//  note.swift
//  NoteApp
//
//  Created by Super Charge 1 on 29/10/26.
//

import SwiftUI

struct Note: Identifiable{
    var id: String {
        title + subtitle + description
    }
    var title: String
    var subtitle: String
    var description: String
    static let sampleNotes: [Note] = [
        Note(title: "Title 1", subtitle: "Subtitle 1", description: "Description 1"),
        Note(title: "Title 2", subtitle: "Subtitle 2", description: "Description 2"),
        Note(title: "Title 3", subtitle: "Subtitle 3", description: "Description 3")
        ]
}
