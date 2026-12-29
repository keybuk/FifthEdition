//
//  ContentList.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import SwiftUI

/// View displaying a list of content, usually grouped by source.
///
/// Only the content of sources that the window's ``Navigation`` doesn't hide is listed.
struct ContentList<Content, ID: Hashable, Row: View>: View {
    /// What the window is displaying.
    @Environment(Navigation.self) private var navigation

    /// Content to list.
    private let groups: [SourceGroup<Content>]

    /// Whether each source has a section of its own.
    private let hasSections: Bool

    /// Identity of content in the list.
    private let id: KeyPath<Content, ID>

    /// Makes the view of content in the list.
    private let row: (Content) -> Row

    /// Number of times that the list has been rebuilt.
    @State private var rebuildCount = 0

    /// Identity of the content selected.
    @Binding private var selection: ID?

    /// Creates a view of a list of content.
    /// - Parameters:
    ///   - groups: Content to list.
    ///   - hasSections: Whether each source has a section of its own.
    ///   - id: Identity of content in the list.
    ///   - selection: Identity of the content selected.
    ///   - row: Makes the view of content in the list.
    init(
        groups: [SourceGroup<Content>],
        hasSections: Bool = true,
        id: KeyPath<Content, ID>,
        selection: Binding<ID?>,
        @ViewBuilder row: @escaping (Content) -> Row,
    ) {
        self.groups = groups
        self.hasSections = hasSections
        self.id = id
        self.row = row
        _selection = selection
    }

    var body: some View {
        let shownGroups = groups.filter { !navigation.hiddenSources.contains($0.source.id) }
        let listedSelection = ListedSelection(
            isListed: shownGroups.contains { $0.contents.contains { $0[keyPath: id] == selection } },
            selection: selection,
        )

        ScrollViewReader { list in
            List(selection: $selection) {
                rows(of: shownGroups)
            }
            .overlay {
                if groups.isEmpty, navigation.selection.isShowingSearchResults {
                    ContentUnavailableView.search(text: navigation.searchText)
                } else if !groups.isEmpty, shownGroups.isEmpty {
                    ContentUnavailableView(
                        "No Sources Selected",
                        systemImage: "line.3.horizontal.decrease.circle",
                        description: Text("Every source with this content is hidden."),
                    )
                }
            }
            // Content may be selected by opening a reference to it, rather than in the list.
            .onChange(of: selection, initial: true) {
                // Looking for content that isn't listed takes as long as making every row.
                if let selection, listedSelection.isListed {
                    // A list that isn't shown yet stops short, so scroll once it has been.
                    Task { list.scrollTo(selection) }
                }
            }
            .id(rebuildCount)
        }
        .onChange(of: listedSelection) { old, new in
            // A list doesn't highlight its selection again when the row for it returns, but a new list does.
            if new.isListed, !old.isListed, new.selection == old.selection {
                rebuildCount += 1
            }
        }
    }

    /// Returns the rows of the list, in sections if it has them.
    /// - Parameter groups: Content that isn't hidden.
    /// - Returns: Content of the list.
    @ViewBuilder
    private func rows(of groups: [SourceGroup<Content>]) -> some View {
        if hasSections {
            ForEach(groups) { group in
                Section(group.source.name) {
                    ForEach(group.contents, id: id) { content in
                        row(content)
                    }
                }
            }
        } else {
            ForEach(groups.flatMap(\.contents), id: id) { content in
                row(content)
            }
        }
    }
}

/// Content selected, and whether there is a row for it.
private struct ListedSelection<ID: Hashable>: Equatable {
    /// Whether the content is in the list.
    let isListed: Bool

    /// Identity of the content selected.
    let selection: ID?
}

extension ContentList where Content: DecodableContent, ID == ContentIdentity {
    /// Creates a view of a list of content of one kind.
    /// - Parameters:
    ///   - groups: Content to list.
    ///   - hasSections: Whether each source has a section of its own.
    ///   - selection: Identity of the content selected.
    ///   - row: Makes the view of content in the list.
    init(
        groups: [SourceGroup<Content>],
        hasSections: Bool = true,
        selection: Binding<ContentIdentity?>,
        @ViewBuilder row: @escaping (Content) -> Row,
    ) {
        self.init(groups: groups, hasSections: hasSections, id: \.identity, selection: selection, row: row)
    }
}

#Preview {
    @Previewable @State var selection: ContentIdentity?

    ContentList(groups: [
        SourceGroup(contents: [
            Creature(name: "Aarakocra Aeromancer", source: "XMM", page: 10),
            Creature(name: "Aboleth", source: "XMM", page: 12),
        ], source: Source(id: "XMM", name: "Monster Manual (2024)", published: nil)),
    ], selection: $selection) { creature in
        ContentRow(creature)
    }
    .environment(Navigation())
}
