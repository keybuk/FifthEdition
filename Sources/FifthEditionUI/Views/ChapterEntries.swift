//
//  ChapterEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

/// View displaying the text of a chapter of a book or adventure, as the rows of a lazy stack.
///
/// Each row is identified by its index path, so that a scroll view can scroll to one that hasn't been created yet.
///
/// Unlike the other views of entries, this doesn't use `idealHeight()`, which would create all of the rows to find
/// their height.
struct ChapterEntries: View {
    /// Chapter to display.
    private let chapter: Entry

    /// Creates a view displaying the text of a chapter.
    /// - Parameter chapter: Chapter to display.
    init(_ chapter: Entry) {
        self.chapter = chapter
    }

    var body: some View {
        LazyVStack(alignment: .leading, spacing: 8) {
            ForEach(EntryRow.rows(of: chapter)) { row in
                EntryView(row.entry)
                    .entryDepth(row.depth)
            }
        }
        .scrollTargetLayout()
    }
}

#Preview {
    ScrollView {
        ChapterEntries(.section(.init(name: "The Cellar", entries: [
            "It is dark, and something is moving.",
            .entries(.init(name: "Barrels", entries: [
                "There are twelve barrels here.",
                .entries(.init(name: "Behind the Barrels", entries: [
                    .entries(.init(name: "Rats", entries: ["There are many.", "Too many."])),
                    .list(.init(items: ["A rat", "Another rat"])),
                ])),
            ])),
            .insetReadaloud(.init(entries: ["\"Squeak,\" says the rat."])),
        ])))
        .padding()
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .frame(width: 400, height: 500)
}
