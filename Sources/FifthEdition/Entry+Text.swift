//
//  Entry+Text.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

public extension Entry {
    /// Whether the entry is text.
    ///
    /// Strings, integers, and inline entries made only of those are text, which `AttributedString(entry:locale:)`
    /// formats. Any other entry, such as a list or a table, is not.
    var isText: Bool {
        switch self {
        case .string, .integer: true
        case let .inline(block), let .inlineBlock(block): block.entries.allSatisfy(\.isText)
        default: false
        }
    }
}
