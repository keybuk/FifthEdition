//
//  MarkupReference+URL.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import FifthEdition
import Foundation

public extension MarkupReference {
    /// Path of the URL of a reference.
    private static let urlPath = "reference"

    /// URL of a link to the reference.
    ///
    /// SwiftUI only responds to a tap on part of a text view when that part has a link, so a markup style gives the
    /// text of a reference a link with this URL. The URL holds the whole reference, opens nothing outside of the app,
    /// and is turned back into the reference by ``init(url:)``.
    var url: URL? {
        URL(markupPath: Self.urlPath, value: self)
    }

    /// Creates a reference from the URL of a link to it.
    /// - Parameter url: URL of a link, as given by ``url``.
    /// - Returns: `nil` if the URL is not that of a reference.
    init?(url: URL) {
        guard let reference = url.markupValue(Self.self, path: Self.urlPath) else { return nil }

        self = reference
    }
}
