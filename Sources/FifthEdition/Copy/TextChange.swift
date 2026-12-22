//
//  TextChange.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// Change that a copy makes to text.
///
/// A `String` makes the change to itself, and a value that holds text passes it on to the strings in the fields the
/// change reaches, however deeply they are nested.
///
/// ```swift
/// let attack: Entry = "{@atk mw} {@hit 4} to hit, reach 5 ft."
/// try attack.applying(.addToHit(2))
/// // "{@atk mw} {@hit 6} to hit, reach 5 ft."
/// ```
///
/// ## Format
/// Each change is a JSON object whose `mode` names it:
///
/// | Mode | Case |
/// | --- | --- |
/// | `replaceName` | ``replace(_:in:)``, in ``TextField/name`` |
/// | `replaceTxt` | ``replace(_:in:)``, in the fields under `props`, where `null` is ``TextField/text`` |
/// | `scalarAddDc` | ``addToDC(_:)`` |
/// | `scalarAddHit` | ``addToHit(_:)`` |
///
/// A replacement holds its pattern under `replace`, with JavaScript flags under `flags`, its replacement under `with`,
/// and `tagInsensitive`. Variables are filled when a copy applies its changes, so ``replaceVariables(_:)`` is never
/// decoded.
public enum TextChange: Equatable, Hashable, Sendable {
    /// Adds to the save DC in every `{@dc}` tag.
    case addToDC(Int)

    /// Adds to the attack bonus in every `{@hit}` tag.
    case addToHit(Int)

    /// Replaces matches of a pattern in some fields of the value.
    case replace(Replacement, in: Set<TextField> = TextField.defaults)

    /// Fills each `<$variable$>` placeholder.
    case replaceVariables(CopyVariables)
}

extension TextChange {
    /// The change as it applies inside a field it reaches, where it reaches every string.
    var nested: Self {
        if case let .replace(replacement, _) = self { .replace(replacement, in: Set(TextField.allCases)) } else { self }
    }

    /// Returns whether the change reaches a field.
    /// - Parameter field: Field of the value being changed.
    /// - Returns: `true` when the change reaches `field`.
    func reaches(_ field: TextField) -> Bool {
        if case let .replace(_, fields) = self { fields.contains(field) } else { true }
    }
}
