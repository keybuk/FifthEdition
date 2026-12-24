//
//  ItemEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying an item's description.
///
/// A ``ItemEntries`` view displays an item's description, followed by the rules for its type and properties.
///
/// Together with ``ItemStats`` it makes a complete item:
/// ```swift
/// VStack(alignment: .leading) {
///     ItemStats(item: item)
///     ItemEntries(item: item)
/// }
/// .tint(.statBlock)
/// ```
///
/// The rules are given by ``FifthEdition/BaseItems``, without which only what the item itself says is displayed:
/// ```swift
/// ItemEntries(item: item, baseItems: baseItems)
/// ```
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct ItemEntries: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Item to display.
    private let item: Item

    /// Rules for the types and properties of items, or `nil` to display only what the item says.
    private let baseItems: BaseItems?

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of an item's description.
    ///
    /// - Parameters:
    ///   - item: Item to display.
    ///   - baseItems: Rules for the types and properties of items, or `nil` to display only what the item says.
    ///   - edition: Edition whose format to display the item in, or `nil` for the edition inferred from the item.
    public init(item: Item, baseItems: BaseItems? = nil, edition: Edition? = nil) {
        self.item = item
        self.baseItems = baseItems
        self.edition = edition
    }

    public var body: some View {
        EntryView(item.printedEntries(using: baseItems, edition: edition, locale: locale))
            .entryDepth(.inline)
            .padding(.top, 8)
    }
}

#Preview {
    let item = Item(
        name: "+1 Longbow",
        source: "HB",
        rarity: .uncommon,
        classification: .init(
            type: Sourced(.rangedWeapon, source: "XPHB"),
            weaponCategory: .martial,
            kinds: [.bow, .weapon],
            baseItem: "Longbow|XPHB",
        ),
        attunement: .init(requirement: .restricted("by a ranger")),
        weight: .pounds(2),
        damage: .init(roll: .dice(.d8), type: .piercing),
        properties: .init(
            ammunition: "Arrow|XPHB",
            range: .init(150, long: 600),
            values: [
                Sourced(.ammunition, source: "XPHB"),
                Sourced(.heavy, source: "XPHB"),
                Sourced(.twoHanded, source: "XPHB"),
            ],
        ),
        masteries: [Sourced(.slow, source: "XPHB")],
        bonuses: [.weapons: 1],
        entries: ["You have a +1 bonus to attack and damage rolls made with this magic weapon."],
    )

    let baseItems = BaseItems(
        property: [.init(name: "Heavy", source: "XPHB", property: .heavy, entries: [
            .entries(.init(name: "Heavy", entries: ["You have Disadvantage on attack rolls if you aren't strong."])),
        ])],
        mastery: [.init(name: "Slow", source: "XPHB", entries: ["If you hit a creature, it slows down."])],
    )

    ScrollView {
        VStack(alignment: .leading) {
            ItemStats(item: item)
            ItemEntries(item: item, baseItems: baseItems)
        }
        .tint(.statBlock)
        .padding()
    }
}
