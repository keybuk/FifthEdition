//
//  SidebarItem.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

/// Item that can be selected in the sidebar, each of which has its own list.
enum SidebarItem: Equatable, Hashable, Sendable {
    /// Kind of content.
    case content(ContentKind)

    /// Content of any kind that matches the search.
    case searchResults
}
