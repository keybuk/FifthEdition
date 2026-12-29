//
//  AttributedString+Link.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation

extension AttributedString {
    /// Link of the whole of the text, or `nil` when some of it has none or another.
    var wholeLink: URL? {
        guard let (link, range) = runs[\.link].first, range == startIndex..<endIndex else { return nil }
        return link
    }
}
