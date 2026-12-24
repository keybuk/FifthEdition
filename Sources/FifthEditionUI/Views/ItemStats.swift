//
//  ItemStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying an item's stats in the format of its edition.
///
/// A ``ItemStats`` view displays an item's stats with ``ModernItemStats`` for the modern 5.5e (2024) edition, or
/// with ``LegacyItemStats`` for the legacy 5e (2014) edition.
///
/// The edition is the one inferred from the item unless another is given, so an app can present every item in the
/// format of one edition:
/// ```swift
/// ItemStats(item: item, edition: .modern)
/// ```
///
/// ## Styling
/// The item's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be used
/// to apply the standard coloring to these elements while still using the primary UI color for the values for higher
/// contrast on a display:
/// ```swift
/// ItemStats(item: item)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct ItemStats: View {
    /// Item to display.
    private let item: Item

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of an item's stats.
    ///
    /// - Parameters:
    ///   - item: Item to display.
    ///   - edition: Edition whose format to display the item in, or `nil` for the edition inferred from the item.
    public init(item: Item, edition: Edition? = nil) {
        self.item = item
        self.edition = edition
    }

    public var body: some View {
        switch edition ?? item.inferredEdition {
        case .legacy: LegacyItemStats(item: item)
        case .modern: ModernItemStats(item: item)
        }
    }
}

#Preview("Inferred (Modern)") {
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
        entries: [],
    )

    ScrollView {
        ItemStats(item: item)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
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
        ItemStats(item: item)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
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
        ItemStats(item: item, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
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
        entries: [],
    )

    ScrollView {
        ItemStats(item: item, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}
