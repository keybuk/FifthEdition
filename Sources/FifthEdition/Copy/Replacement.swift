//
//  Replacement.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import MemberwiseInit

/// Replacement of text that a copy makes.
@MemberwiseInit(.public)
public struct Replacement: Equatable, Hashable, Sendable {
    /// Text to find.
    @Init(label: "_")
    public var pattern: TextPattern

    /// Text to put in place of each match, in which `$1` stands for the first group of the match, `$&` for the whole
    /// match and `$$` for a dollar sign, as in JavaScript.
    public var replacement: String

    /// Whether to replace text inside markup tags as well, see <doc:Markup>.
    public var isTagInsensitive: Bool = false
}
