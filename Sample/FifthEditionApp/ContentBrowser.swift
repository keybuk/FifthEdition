//
//  ContentBrowser.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import SwiftUI

/// View displaying a list of content grouped by source, with the content selected in the list beside it.
struct ContentBrowser<Content: PublishedContent, Row: View, Detail: View>: View {
    /// Makes the view of the content selected.
    private let detail: (Content) -> Detail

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
    ///   - detail: Makes the view of the content selected.
    init(
        groups: [SourceGroup<Content>],
        selection: Binding<UID?>,
        @ViewBuilder row: @escaping (Content) -> Row,
        @ViewBuilder detail: @escaping (Content) -> Detail,
    ) {
        self.detail = detail
        self.groups = groups
        self.row = row
        _selection = selection
    }

    var body: some View {
        NavigationSplitView {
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
                        // The list of a tab that isn't shown yet stops short, so scroll once the tab has changed.
                        Task { list.scrollTo(selection) }
                    }
                }
            }
            .navigationSplitViewColumnWidth(min: 200, ideal: 280)
        } detail: {
            if let content = selectedContent {
                ScrollView {
                    detail(content)
                        .referencePopover()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                }
                .textSelection(.enabled)
                // Start at the top each time the selection changes.
                .id(content.uid)
            } else {
                ContentUnavailableView("No Selection", systemImage: "book")
            }
        }
        #if os(macOS)
        // A split view touching the sidebar of the tabs extends beneath it, and insets the detail by its width twice.
        .padding(.leading, 1)
        #endif
    }

    /// Content selected, or `nil` when none is.
    private var selectedContent: Content? {
        guard let selection else { return nil }
        return groups.lazy.flatMap(\.contents).first { $0.uid == selection }
    }
}

#Preview {
    @Previewable @State var selection: UID?

    let groups = [
        SourceGroup(contents: [
            Creature(name: "Aarakocra Aeromancer", source: "XMM", page: 10),
            Creature(name: "Aboleth", source: "XMM", page: 12),
        ], name: "Monster Manual (2024)", source: "XMM"),
    ]

    ContentBrowser(groups: groups, selection: $selection) { creature in
        ContentRow(creature)
    } detail: { creature in
        Text(verbatim: creature.name)
    }
    .environment(Library())
    .environment(Navigation())
}
