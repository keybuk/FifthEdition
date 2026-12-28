//
//  ReferencedContentView.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

/// View that finds the content of a reference once it appears, and displays it.
///
/// The closure given to `entryStatblock` runs again whenever the view that uses it is updated, so it only passes the
/// reference to this view, which looks for the content once and keeps it.
struct ReferencedContentView: View {
    /// Content that the reference is looked up in.
    @Environment(Library.self) private var library

    /// Content of the reference, or `nil` when it hasn't been found.
    @State private var content: ReferencedContent?

    /// Whether the content has been looked for.
    @State private var isFinished = false

    /// Reference to the content to display.
    private let reference: MarkupReference?

    /// Creates a view of the content of a reference.
    /// - Parameter reference: Reference to the content to display.
    init(_ reference: MarkupReference?) {
        self.reference = reference
    }

    var body: some View {
        Group {
            if let content {
                ReferencedContentDetail(content)
            } else if isFinished {
                Text("Not in the library")
                    .foregroundStyle(.secondary)
            } else {
                ProgressView()
            }
        }
        .task(id: reference) {
            isFinished = false
            content = if let reference { library.content(for: reference) } else { nil }
            isFinished = true
        }
    }
}

#Preview("Not Found") {
    ReferencedContentView(.content(.creature, name: "Aboleth", source: "XMM"))
        .padding()
        .environment(Library())
        .environment(PopoverQueue())
}
