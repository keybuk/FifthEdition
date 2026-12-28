//
//  Entry+Link+Reference.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation

public extension Entry.Link.Internal {
    /// Reference to the page that the link opens.
    ///
    /// This is the same reference that a tag for the page in inline markup has, so an app can open both in the same
    /// way. Its hash is URL-encoded, and is followed by the additional key-value pairs of the link:
    /// ```swift
    /// Entry.Link.Internal(path: "spells.html", hash: "Magic Missile", subhashes: [
    ///     .init(key: "scaled", values: ["3"]),
    /// ]).reference
    /// // .page(path: "spells.html", hash: "magic%20missile,scaled:3")
    /// ```
    var reference: MarkupReference {
        let hash = if let hash, hashPreEncoded != true { hash.hashEncoded } else { hash }
        let encoded = subhashes.reduce(hash ?? "") { $0 + "," + $1.encoded }
        return .page(path: path, hash: !encoded.isEmpty ? encoded : nil)
    }
}

private extension Entry.Link.Internal.Subhash {
    /// Key and values as they are written in a hash, URL-encoded unless they already are.
    var encoded: String {
        if preEncoded == true {
            key + ":" + values.joined(separator: "~")
        } else {
            key.hashEncoded + ":" + values.map(\.hashEncoded).joined(separator: "~")
        }
    }
}

private extension CharacterSet {
    /// Characters that aren't escaped in a hash.
    static let hashAllowed = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyz0123456789-_.!~*'()")
}

private extension String {
    /// String in lowercase, including its escapes, with every other character that isn't allowed in a hash escaped.
    var hashEncoded: String {
        let lowercased = lowercased()
        return (lowercased.addingPercentEncoding(withAllowedCharacters: .hashAllowed) ?? lowercased).lowercased()
    }
}
