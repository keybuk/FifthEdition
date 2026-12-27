//
//  Card+Naming.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

public extension Card {
    /// Whether the name of the card already says its ``value`` and ``suit``, such as "Ace of Swords".
    ///
    /// The value and suit of other cards, such as the Abjurer of the tarokka deck, are only known when they are shown.
    /// This is `false` for a card without both.
    var isNamedForValueAndSuit: Bool {
        guard let value, let suit else { return false }

        // Case is not significant. English names not localized.
        return name.lowercased() == "\(value.formatted()) of \(suit.formatted())".lowercased()
    }
}
