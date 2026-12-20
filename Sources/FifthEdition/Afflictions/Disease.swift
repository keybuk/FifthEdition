//
//  Disease.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

/// Disease affecting a creature.
///
/// Diseases are identified by name, and new diseases can be introduced by any source, for example:
/// ```swift
/// let disease = Disease("Cackle Fever")
/// ```
public struct Disease: Equatable, Hashable, RawRepresentable, Sendable {
    /// Name of the disease.
    public var rawValue: String

    /// Creates a disease with the given name.
    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    /// Creates a disease with the given name.
    public init(_ rawValue: String) {
        self.init(rawValue: rawValue)
    }
}
