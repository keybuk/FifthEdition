//
//  Creature+Properties.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/25.
//

public extension Creature {
    /// Returns the expected token name.
    var tokenName: String {
        String((token?.name ?? name)
            .replacing("Æ", with: "AE")
            .replacing("æ", with: "ae")
            .replacing("\"", with: "")
            .decomposedStringWithCanonicalMapping
            .unicodeScalars
            .filter(\.isASCII))
    }

    /// Returns the expected token path.
    var tokenPath: String? {
        guard hasToken else { return nil }
        return "bestiary/tokens/\(token?.source ?? source)/\(tokenName).webp"
    }

    /// Returns the uid used to reference this creature.
    var uid: String {
        // Lowercasing of English name and source not localized.
        "\(name.lowercased())|\(source.lowercased())"
    }
}
