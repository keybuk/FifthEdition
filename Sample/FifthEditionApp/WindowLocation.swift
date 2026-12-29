//
//  WindowLocation.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

/// Where content is found in a window.
struct WindowLocation: Equatable, Hashable, Sendable {
    /// Kind of the content.
    let kind: ContentKind

    /// Identity of the content.
    let identity: ContentIdentity

    /// Where in the text of a book or adventure, or `nil` for its details and other content.
    var chapter: ChapterLocation?
}
