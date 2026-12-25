//
//  MagicVariant+Requirement.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension MagicVariant {
    /// What an item is, for it to have the magic of a variant.
    ///
    /// An item has to be everything that the requirement gives.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Requirement: Equatable, Hashable, Sendable {
        /// Names that the item may have, or empty for any.
        public var names: Set<String> = []

        /// Source that the item comes from.
        public var source: String?

        /// Type of the item.
        public var type: Sourced<ItemType>?

        /// Category of weapon that the item is.
        public var weaponCategory: WeaponCategory?

        /// Properties of which the item has any, or empty for any item.
        public var properties: Set<Sourced<ItemProperty>> = []

        /// Type of damage that the item does.
        public var damageType: Damage?

        /// Type of spellcasting focus that the item is.
        public var focusType: Item.FocusType?

        /// Kinds of thing that the item is.
        public var kinds: Set<Item.Kind> = []

        /// Properties that homebrew gives the item under names of its own, with the value that each has to have.
        public var customProperties: [String: CustomProperty] = [:]
    }
}

public extension MagicVariant.Requirement {
    /// Returns whether an item is everything that the requirement gives.
    /// - Parameter item: Item to check.
    /// - Returns: `true` when the item meets the requirement.
    func isMet(by item: Item) -> Bool {
        let itemProperties = item.properties?.values ?? []
        return (names.isEmpty || names.contains(item.name))
            && (source == nil || source == item.source)
            && (type == nil || type?.uid == item.classification?.type?.uid)
            && (weaponCategory == nil || weaponCategory == item.classification?.weaponCategory)
            && (properties.isEmpty || !Set(properties.map(\.uid)).isDisjoint(with: itemProperties.map(\.uid)))
            && (damageType == nil || damageType == item.damage?.type)
            && (focusType == nil || focusType == item.focusType)
            && kinds.isSubset(of: item.classification?.kinds ?? [])
            && customProperties.allSatisfy { item.customProperties[$0.key] == $0.value }
    }
}
