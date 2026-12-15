//
//  Creature+ShortName.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/23/26.
//

public extension Creature {
    /// How to generate the shortened form of the creature's name
    enum ShortName: Equatable, Hashable, Sendable {
        /// Use the creature's name.
        case name

        /// Use a custom short name.
        case custom(String)
    }
}

extension Creature {
    /// Returns the shortened form of the creature's name.
    public var shortName: String {
        if isNamedCreature {
            shortNamePart
        } else {
            // Lowercasing of English name not localized.
            "the \(shortNamePart.lowercased())"
        }
    }

    private var shortNamePart: String {
        switch shortNameForm {
        case .name: return name
        case let .custom(custom): return custom
        case nil: break
        }

        // Separate "Given Name, the Description", then separate into words.
        guard let givenName = name.split(separator: ",").first else { return name }
        let words = givenName.split(separator: " ")
        guard let firstWord = words.first, let lastWord = words.last else { return name }

        let dragonType = lastWord.lowercased()
        if dragonType == "dragon" || dragonType == "dracolich",
           DragonAge.allCases.contains(DragonAge(rawValue: firstWord.lowercased()))
        {
            // Dragons use their type.
            return String(lastWord)
        } else if isNamedCreature {
            // Named creatures use their first name.
            return String(firstWord)
        } else {
            // Otherwise use the given name.
            return String(givenName)
        }
    }
}
