//
//  MarkupRoll+URL.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import FifthEdition
import Foundation

public extension MarkupRoll {
    /// Path of the URL of a roll.
    private static let urlPath = "roll"

    /// URL of a link to the roll.
    ///
    /// SwiftUI only responds to a tap on part of a text view when that part has a link, so a markup style gives the
    /// text of a roll a link with this URL. The URL holds the whole roll, opens nothing outside of the app,
    /// and is turned back into the roll by ``init(url:)``.
    var url: URL? {
        URL(markupPath: Self.urlPath, value: self)
    }

    /// Creates a roll from the URL of a link to it.
    /// - Parameter url: URL of a link, as given by ``url``.
    /// - Returns: `nil` if the URL is not that of a roll.
    init?(url: URL) {
        guard let roll = url.markupValue(Self.self, path: Self.urlPath) else { return nil }

        self = roll
    }
}
