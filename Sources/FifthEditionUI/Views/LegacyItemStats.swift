//
//  LegacyItemStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a legacy item's stats.
///
/// A ``LegacyItemStats`` view displays the type, rarity, cost, weight, and the armor, weapon, or vehicle stats of a
/// legacy item, in the format used in the 2014 5e edition books.
///
/// ## Styling
/// The item's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be used
/// to apply the standard coloring to these elements while still using the primary UI color for the values for higher
/// contrast on a display:
/// ```swift
/// LegacyItemStats(item: item)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct LegacyItemStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Item to display.
    private let item: Item

    /// Creates a view of an item's stats.
    ///
    /// - Parameter item: Item to display.
    public init(item: Item) {
        self.item = item
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("\(item.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontDesign(.serif)
                .fontWeight(.semibold)
                .foregroundStyle(.tint)

            ItemSummary(item: item, edition: .legacy)

            if let cost = item.cost {
                Stat("Cost:", "\(cost, format: .cost(case: .lowercased), style: markupStyle, locale: locale)")
            }

            if let weight = item.weight {
                Stat("Weight:", "\(weight, style: markupStyle, locale: locale)")
            }

            if let armor = item.armor, armor.givesArmorClass {
                Stat("Armor Class:", "\(armor, style: markupStyle, locale: locale)")
            }

            if let damage = item.damage {
                Stat(
                    "Damage:",
                    "\(damage, format: .weaponDamage(case: .lowercased), style: markupStyle, locale: locale)",
                )
            }

            if let properties = item.properties {
                Stat(
                    "Properties:",
                    "\(properties, format: .itemProperties(case: .lowercased, ammunition: .hidden), style: markupStyle, locale: locale)",
                )
            }

            if !item.masteries.isEmpty {
                Stat("Mastery:", "\(item.masteries, style: markupStyle, locale: locale)")
            }

            if let transport = item.transport {
                Stat(
                    "Transport:",
                    "\(transport, format: .itemTransport(case: .lowercased), style: markupStyle, locale: locale)",
                )
            }

            if let dimensions = item.dimensions {
                Stat("Dimensions:", "\(dimensions, style: markupStyle, locale: locale)")
            }
        }
        .idealHeight()
    }
}

#Preview {
    let item = Item(
        name: "+1 Longbow",
        source: "HB",
        edition: .legacy,
        rarity: .uncommon,
        classification: .init(
            type: Sourced(.rangedWeapon),
            weaponCategory: .martial,
            kinds: [.bow, .weapon],
            baseItem: "Longbow|PHB",
        ),
        attunement: .init(requirement: .restricted("by a ranger")),
        weight: .pounds(2),
        damage: .init(roll: .dice(.d8), type: .piercing),
        properties: .init(
            ammunition: "Arrow|PHB",
            range: .init(150, long: 600),
            values: [Sourced(.ammunition), Sourced(.heavy), Sourced(.twoHanded)],
        ),
        bonuses: [.weapons: 1],
        entries: [],
    )

    ScrollView {
        LegacyItemStats(item: item)
            .tint(.statBlock)
            .padding()
    }
}
