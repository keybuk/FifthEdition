//
//  ContentList.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import SwiftUI

/// View displaying a list of content grouped by source.
struct ContentList<Content: PublishedContent, Row: View>: View {
    /// Content to list.
    private let groups: [SourceGroup<Content>]

    /// Makes the view of content in the list.
    private let row: (Content) -> Row

    /// Identity of the content selected.
    @Binding private var selection: UID?

    /// Creates a view of a list of content.
    /// - Parameters:
    ///   - groups: Content to list.
    ///   - selection: Identity of the content selected.
    ///   - row: Makes the view of content in the list.
    init(
        groups: [SourceGroup<Content>],
        selection: Binding<UID?>,
        @ViewBuilder row: @escaping (Content) -> Row,
    ) {
        self.groups = groups
        self.row = row
        _selection = selection
    }

    var body: some View {
        ScrollViewReader { list in
            List(selection: $selection) {
                ForEach(groups) { group in
                    Section(group.name) {
                        ForEach(group.contents, id: \.uid) { content in
                            row(content)
                        }
                    }
                }
            }
            // Content may be selected by opening a reference to it, rather than in the list.
            .onChange(of: selection, initial: true) {
                if let selection {
                    // A list that isn't shown yet stops short, so scroll once it has been.
                    Task { list.scrollTo(selection) }
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var selection: UID?

    ContentList(groups: [
        SourceGroup(contents: [
            Creature(name: "Aarakocra Aeromancer", source: "XMM", page: 10),
            Creature(name: "Aboleth", source: "XMM", page: 12),
        ], name: "Monster Manual (2024)", source: "XMM"),
    ], selection: $selection) { creature in
        ContentRow(creature)
    }
}
