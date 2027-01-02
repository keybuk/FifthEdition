//
//  TokenProviding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

/// Content that may have a token image, to stand for it on a map.
///
/// The image is found by the name and source of the content, or of the other content whose ``token`` it uses, within
/// the ``tokenDirectory`` for that kind of content:
///
/// ```swift
/// let creature = Creature(name: "Blink Dog", source: "XMM", ..., hasToken: true)
/// creature.tokenPath
/// // "bestiary/tokens/XMM/Blink Dog.webp"
/// ```
///
/// Homebrew has images of its own, so it may give the ``tokenHref`` of one instead, which has no ``tokenPath``.
public protocol TokenProviding: CodableContent {
    /// Relative path, within the 5etools image archive, of the directory with the tokens of this kind of content.
    static var tokenDirectory: String { get }

    /// Whether the content has a token image of its own.
    var hasToken: Bool { get set }

    /// Other content whose token image this content uses.
    var token: CreatureToken? { get set }

    /// Token image, as a path or URL.
    ///
    /// For homebrew use only.
    var tokenHref: MediaHref? { get set }

    /// Name of the token image, which is that of the content with only the characters that are used in file names.
    var tokenName: String { get }

    /// Relative path of the token image within the 5etools image archive, or `nil` when the content has none.
    var tokenPath: String? { get }
}

public extension TokenProviding {
    /// Name of the token image, which is that of the content with only the characters that are used in file names.
    var tokenName: String {
        String((token?.name ?? name)
            .replacing("Æ", with: "AE")
            .replacing("æ", with: "ae")
            .replacing("\"", with: "")
            .decomposedStringWithCanonicalMapping
            .unicodeScalars
            .filter(\.isASCII))
    }

    /// Relative path of the token image within the 5etools image archive, or `nil` when the content has none.
    var tokenPath: String? {
        // Content that uses the token of another needn't say that it has one.
        guard hasToken || token != nil else { return nil }

        return "\(Self.tokenDirectory)/\(token?.source ?? source)/\(tokenName).webp"
    }
}
