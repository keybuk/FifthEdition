//
//  ArmorProficiency.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Armor that a creature may have proficiency with.
public enum ArmorProficiency: Equatable, Hashable, Sendable {
    /// Particular armor.
    case armor(UID)

    /// Every kind of armor in a category.
    case category(ArmorCategory)
}

extension ArmorProficiency: ProficiencyValue {
    public typealias ProficiencyGroup = AnyProficiencyGroup

    /// Initialize from the name of a category, or the identifier of armor.
    /// - Parameter proficiencyName: Name such as `medium`, or identifier such as `spiked armor|scag`.
    public init?(proficiencyName: String) {
        if let category = ArmorCategory(rawValue: proficiencyName) {
            self = .category(category)
        } else if let uid = UID(string: proficiencyName) {
            self = .armor(uid)
        } else {
            return nil
        }
    }

    /// Name of the category, or identifier of the armor.
    public var proficiencyName: String {
        switch self {
        case let .armor(uid): uid.string
        case let .category(category): category.rawValue
        }
    }
}
