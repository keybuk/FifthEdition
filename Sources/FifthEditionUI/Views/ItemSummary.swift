//
//  ItemSummary.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying what an item is, in the lines beneath its name.
///
/// The first line has the type of the item, its rarity, and whether it requires attunement. The second has more about
/// what a weapon is, and isn't displayed for other items.
struct ItemSummary: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Item to display.
    private let item: Item

    /// Edition to display in.
    private let edition: Edition

    /// Creates a view of what an item is.
    ///
    /// - Parameters:
    ///   - item: Item to display.
    ///   - edition: Edition whose format to display the item in.
    init(item: Item, edition: Edition) {
        self.item = item
        self.edition = edition
    }

    var body: some View {
        Group {
            if let summary {
                summary
            }
            if let subtype = classification(.subtype) {
                subtype
            }
        }
        .foregroundStyle(edition == .legacy ? Color.primary : Color.secondary)
        .italic()
    }

    /// Type, rarity, and attunement of the item, or `nil` when it has none of them.
    private var summary: Text? {
        let typeAndRarity: Text? = switch (classification(.type), rarity) {
        case let (type?, rarity?): Text("\(type), \(rarity)", bundle: .module)
        case let (type?, nil): type
        case let (nil, rarity?): rarity
        case (nil, nil): nil
        }
        return switch (typeAndRarity, attunement) {
        case let (typeAndRarity?, attunement?): Text("\(typeAndRarity) (\(attunement))", bundle: .module)
        case let (typeAndRarity?, nil): typeAndRarity
        case let (nil, attunement): attunement
        }
    }

    /// What a character needs in order to attune to the item, or `nil` when it needs no attunement.
    private var attunement: Text? {
        guard let attunement = item.attunement else { return nil }

        let format: Item.Attunement.FormatStyle = switch edition {
        case .legacy: .itemAttunement(case: .lowercased)
        case .modern: .itemAttunement(case: .capitalized)
        }
        return Text("\(attunement, format: format, style: markupStyle, locale: locale)", bundle: .module)
    }

    /// Rarity of the item, or `nil` when the books don't print it.
    private var rarity: Text? {
        guard let rarity = item.rarity, rarity.isPrinted else { return nil }

        let format: Rarity.FormatStyle = switch edition {
        case .legacy: .rarity(case: .lowercased)
        case .modern: .rarity(case: .capitalized)
        }
        return Text("\(rarity, format: format, style: markupStyle, locale: locale)", bundle: .module)
    }

    /// Returns part of what kind of thing the item is.
    /// - Parameter part: Part to return.
    /// - Returns: The part, or `nil` when the item has none.
    private func classification(_ part: Item.Classification.FormatStyle.Part) -> Text? {
        guard let classification = item.classification else { return nil }

        let format: Item.Classification.FormatStyle = switch edition {
        case .legacy: .itemClassification(case: .firstCapitalized, part: part)
        case .modern: .itemClassification(case: .capitalized, part: part)
        }
        guard !classification.formatted(format).isEmpty else { return nil }

        return Text("\(classification, format: format, style: markupStyle, locale: locale)", bundle: .module)
    }
}

#Preview("Weapon") {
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
        VStack(alignment: .leading) {
            ItemSummary(item: item, edition: .modern)
            ItemSummary(item: item, edition: .legacy)
        }
        .tint(.statBlock)
        .padding()
    }
}
