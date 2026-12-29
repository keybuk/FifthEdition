//
//  ContentSelection.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

/// What is selected in the sidebar, and in the list for each of its items.
struct ContentSelection: Equatable, Hashable, Sendable {
    /// Location of the content selected in the list for each kind.
    private var contents: [ContentKind: WindowLocation] = [:]

    /// Whether the search results are shown in place of the content of ``kind``.
    private(set) var isShowingSearchResults = false

    /// Kind of content last selected, or `nil` when none is.
    private var kind: ContentKind? = .creatures

    /// Location of the content displayed with the search results, or `nil` when none is.
    ///
    /// This isn't one of the results when it was opened by a reference from one.
    private(set) var searchResultLocation: WindowLocation?

    /// Location of the content displayed, or `nil` when none is.
    var location: WindowLocation? {
        if isShowingSearchResults { return searchResultLocation }
        guard let kind else { return nil }
        return contents[kind]
    }

    /// Search result selected in the list, or `nil` when none is.
    ///
    /// A list only has a row for a book or adventure, so this doesn't have the chapter displayed.
    var searchResult: WindowLocation? {
        get {
            guard let searchResultLocation else { return nil }
            return WindowLocation(kind: searchResultLocation.kind, identity: searchResultLocation.identity)
        }
        set {
            guard newValue != searchResult else { return }
            searchResultLocation = newValue
        }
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
            contents[kind]?.identity
        }
        set {
            // Selecting the book or adventure whose chapter is displayed shouldn't leave the chapter.
            guard newValue != contents[kind]?.identity else { return }
            contents[kind] = if let newValue { WindowLocation(kind: kind, identity: newValue) } else { nil }
        }
    }

    /// Selects content in the list for its kind.
    /// - Parameter location: Location of the content.
    mutating func open(_ location: WindowLocation) {
        contents[location.kind] = location
        sidebarItem = .content(location.kind)
    }

    /// Displays content with the search results.
    /// - Parameter location: Location of the content.
    mutating func openInSearchResults(_ location: WindowLocation) {
        searchResultLocation = location
        isShowingSearchResults = true
    }

    /// Shows the search results, leaving the content displayed as it is.
    mutating func startSearching() {
        guard !isShowingSearchResults else { return }
        searchResultLocation = location
        isShowingSearchResults = true
    }

    /// Returns from the search results to the list for a kind, leaving the content displayed as it is.
    mutating func stopSearching() {
        if isShowingSearchResults, let searchResultLocation {
            open(searchResultLocation)
        } else if kind == nil {
            // Going back to the sidebar on iPhone leaves no kind to return to.
            kind = .creatures
        }
        isShowingSearchResults = false
        searchResultLocation = nil
    }
}
