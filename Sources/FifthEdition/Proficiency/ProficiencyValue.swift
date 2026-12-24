//
//  ProficiencyValue.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Type that creatures may have proficiency with.
///
/// ``Proficiencies`` holds values of a conforming type, and uses the requirements to code them.
public protocol ProficiencyValue: Equatable, Hashable, Sendable {
    /// Groups of values that a player may choose any of.
    associatedtype ProficiencyGroup: CaseIterable, Hashable, RawRepresentable, Sendable
        where ProficiencyGroup.RawValue == String

    /// Initialize from the name used in data files for proficiency with a value.
    /// - Parameter proficiencyName: Name such as `sleight of hand` or `str`.
    init?(proficiencyName: String)

    /// Name used in data files for proficiency with the value.
    var proficiencyName: String { get }
}

/// Group of every value that a creature may have proficiency with.
public enum AnyProficiencyGroup: String, CaseIterable, Sendable {
    /// Any value.
    case any
}
