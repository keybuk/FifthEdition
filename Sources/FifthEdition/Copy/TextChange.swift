//
//  TextChange.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// Change that a copy makes to text.
///
/// A `String` makes the change to itself, and a value that holds text passes it on to the strings in the properties
/// the change reaches, however deeply they are nested.
///
/// ```swift
/// let attack: Entry = "{@atk mw} {@hit 4} to hit, reach 5 ft."
/// try attack.applying(.addToHit(2))
/// // "{@atk mw} {@hit 6} to hit, reach 5 ft."
/// ```
public enum TextChange: Equatable, Hashable, Sendable {
    /// Adds to the save DC in every `{@dc}` tag.
    case addToDC(Int)

    /// Adds to the attack bonus in every `{@hit}` tag.
    case addToHit(Int)

    /// Replaces matches of a pattern in some properties of the value.
    case replace(Replacement, in: Set<TextProperty> = TextProperty.defaults)

    /// Fills each `<$variable$>` placeholder.
    case replaceVariables(CopyVariables)
}

extension TextChange {
    /// The change as it applies inside a property it reaches, where it reaches every string.
    var nested: Self {
        if case let .replace(replacement, _) = self {
            .replace(replacement, in: Set(TextProperty.allCases))
        } else {
            self
        }
    }

    /// Returns whether the change changes a property.
    /// - Parameter property: Property of the value being changed.
    /// - Returns: `true` when the change changes `property`.
    func changes(_ property: TextProperty) -> Bool {
        if case let .replace(_, properties) = self { properties.contains(property) } else { true }
    }
}
