//
//  ReferencedEntryView.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View that finds the feature or feat that an entry refers to once it appears, and displays it in the entry's place.
///
/// The closures given to `entryFeat` and the like run again whenever the view that uses them is updated, so they only
/// pass the entry to this view, which looks for the content once and keeps it.
struct ReferencedEntryView: View {
    /// Content that the feature or feat is looked up in.
    @Environment(Library.self) private var library

    /// Entry to display, or `nil` when the feature or feat hasn't been found.
    @State private var entry: Entry?

    /// Whether the feature or feat has been looked for.
    @State private var isFinished = false

    /// Entry that refers to the feature or feat.
    private let reference: Entry

    /// Creates a view of the feature or feat that an entry refers to.
    /// - Parameter reference: Entry that refers to it.
    init(_ reference: Entry) {
        self.reference = reference
    }

    var body: some View {
        Group {
            if let entry {
                EntryView(entry)
            } else if isFinished {
                Text("Not in the library")
                    .foregroundStyle(.secondary)
            } else {
                ProgressView()
            }
        }
        .task(id: reference) {
            isFinished = false
            entry = library.entry(for: reference)
            isFinished = true
        }
    }
}

#Preview("Not Found") {
    ReferencedEntryView(.refFeat(.init("Archery|XPHB")))
        .padding()
        .environment(Library())
        .environment(PopoverQueue())
}
