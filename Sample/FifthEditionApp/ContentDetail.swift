//
//  ContentDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import SwiftUI

/// View displaying the content selected in a list.
struct ContentDetail<Content: DecodableContent, Detail: View>: View {
    /// Makes the view of the content selected.
    private let detail: (Content) -> Detail

    /// Content listed.
    private let groups: [SourceGroup<Content>]

    /// Identity of the content selected.
    private let selection: ContentIdentity?

    /// Creates a view of the content selected in a list.
    /// - Parameters:
    ///   - groups: Content listed.
    ///   - selection: Identity of the content selected.
    ///   - detail: Makes the view of the content selected.
    init(
        groups: [SourceGroup<Content>],
        selection: ContentIdentity?,
        @ViewBuilder detail: @escaping (Content) -> Detail,
    ) {
        self.detail = detail
        self.groups = groups
        self.selection = selection
    }

    var body: some View {
        if let content = selectedContent {
            ScrollView {
                detail(content)
                    .referencePopover()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
            }
            .textSelection(.enabled)
            // Start at the top each time the selection changes.
            .id(content.identity)
        } else {
            ContentUnavailableView("No Selection", systemImage: "book")
        }
    }

    /// Content selected, or `nil` when none is.
    private var selectedContent: Content? {
        guard let selection else { return nil }
        return groups.lazy.flatMap(\.contents).first { $0.identity == selection }
    }
}

#Preview {
    let aboleth = Creature(name: "Aboleth", source: "XMM", page: 12)

    ContentDetail(groups: [
        SourceGroup(contents: [aboleth], source: Source(id: "XMM", name: "Monster Manual (2024)", published: nil)),
    ], selection: aboleth.identity) { creature in
        Text(verbatim: creature.name)
    }
    .environment(Library())
    .environment(Navigation())
    .environment(PopoverQueue())
}

#Preview("No Selection") {
    ContentDetail(groups: [SourceGroup<Creature>](), selection: nil) { creature in
        Text(verbatim: creature.name)
    }
    .environment(Library())
    .environment(Navigation())
    .environment(PopoverQueue())
}
