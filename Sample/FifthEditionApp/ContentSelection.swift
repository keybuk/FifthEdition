//
//  ContentSelection.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

/// What is selected in the sidebar, and in the list for each of its items.
struct ContentSelection: Equatable, Hashable, Sendable {
    /// Identity of the content selected in the list for each kind.
    private var contents: [ContentKind: ContentIdentity] = [:]

    /// Whether the search results are shown in place of the content of ``kind``.
    private(set) var isShowingSearchResults = false

    /// Kind of content last selected, or `nil` when none is.
    private var kind: ContentKind? = .creatures

    /// Location of the content displayed with the search results, or `nil` when none is.
    ///
    /// This isn't one of the results when it was opened by a reference from one.
    var searchResult: WindowLocation?

    /// Location of the content displayed, or `nil` when none is.
    var location: WindowLocation? {
        if isShowingSearchResults { return searchResult }
        guard let kind, let identity = contents[kind] else { return nil }
        return WindowLocation(kind: kind, identity: identity)
    }

    /// Item selected in the sidebar, or `nil` when none is.
    var sidebarItem: SidebarItem? {
        get {
            if isShowingSearchResults { .searchResults } else { kind.map(SidebarItem.content) }
        }
        set {
            switch newValue {
            case let .content(kind):
                isShowingSearchResults = false
                self.kind = kind
            case .searchResults:
                isShowingSearchResults = true
            case nil:
                isShowingSearchResults = false
                kind = nil
            }
        }
    }

    /// Identity of the content selected in the list for a kind, or `nil` when none is.
    /// - Parameter kind: Kind of content listed.
    subscript(kind: ContentKind) -> ContentIdentity? {
        get {
            contents[kind]
        }
        set {
            contents[kind] = newValue
        }
    }

    /// Selects content in the list for its kind.
    /// - Parameter location: Location of the content.
    mutating func open(_ location: WindowLocation) {
        contents[location.kind] = location.identity
        sidebarItem = .content(location.kind)
    }

    /// Shows the search results, leaving the content displayed as it is.
    mutating func startSearching() {
        guard !isShowingSearchResults else { return }
        searchResult = location
        isShowingSearchResults = true
    }

    /// Returns from the search results to the list for a kind, leaving the content displayed as it is.
    mutating func stopSearching() {
        if isShowingSearchResults, let searchResult {
            open(searchResult)
        } else if kind == nil {
            // Going back to the sidebar on iPhone leaves no kind to return to.
            kind = .creatures
        }
        isShowingSearchResults = false
        searchResult = nil
    }
}
