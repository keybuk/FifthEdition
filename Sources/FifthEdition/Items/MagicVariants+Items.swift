//
//  MagicVariants+Items.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

public extension MagicVariants {
    /// Returns every item that mundane ones become with the magic of the ``variants``.
    ///
    /// ```swift
    /// let longsword = Item(name: "Longsword", ...)
    /// let shortsword = Item(name: "Shortsword", ...)
    /// let magicVariants: MagicVariants = [
    ///     MagicVariant(namePrefix: "+1 ", inherited: Item(name: "+1 Weapon", bonuses: [.weapons: 1], ...), ...),
    /// ]
    /// let magicItems = magicVariants.items(from: [longsword, shortsword])
    /// // magicItems.map(\.name) is ["+1 Longsword", "+1 Shortsword"]
    /// ```
    ///
    /// Each is made with ``MagicVariant/item(from:)``, and is also in the ``lootTables`` that name it.
    ///
    /// - Parameter baseItems: Items that may get the magic, such as ``BaseItems/items``. They can come from any number
    ///   of containers.
    /// - Returns: The items, in the order of the variants, and for each variant in the order of `baseItems`.
    func items(from baseItems: [Item]) -> [Item] {
        variants.flatMap { variant in
            baseItems.compactMap { baseItem in
                guard var item = variant.item(from: baseItem) else { return nil }

                item.lootTables.formUnion(lootTables[item.uid] ?? [])
                return item
            }
        }
    }
}
