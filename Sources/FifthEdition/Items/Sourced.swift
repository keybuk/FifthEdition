//
//  Sourced.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Identifier of some rules, with the source that they are from.
///
/// The type, properties and masteries of an item each have rules in more than one source, and an item says which of
/// them it uses. For example, a longsword from the 2024 Player's Handbook has the 2024 rules for versatile weapons:
///
/// ```swift
/// Sourced(ItemProperty.versatile, source: "XPHB")
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Sourced<Value: RawRepresentable<String> & TagCoding & Hashable & Sendable>: Equatable, Hashable, Sendable
    where Value.Tag == String
{
    /// Identifier of the rules.
    @Init(label: "_")
    public var value: Value

    /// Source identifier the rules come from.
    public var source: String = "PHB"

    /// Qualification of the value, such as `unless mounted`.
    ///
    /// May contain inline markup, see <doc:Markup>.
    public var note: String?
}

extension Sourced: Comparable where Value: Comparable {
    /// Compares by the identifier, and then by the source and note so that the order doesn't vary.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        (lhs.value, lhs.source, lhs.note ?? "") < (rhs.value, rhs.source, rhs.note ?? "")
    }
}

public extension Sourced {
    /// Tag and source of the rules, in the form that content is identified by.
    var uid: UID {
        UID(Value.tag(for: value) ?? value.rawValue, source: source)
    }
}
