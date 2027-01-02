//
//  Item+PrintedEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Item {
    /// Returns the text of the item as it is read, with the rules that apply to it.
    ///
    /// The books give the rules for each type of item and each property once, in the chapter on equipment. This follows
    /// the description of the item with those that apply to it, so that they are at hand wherever the item is shown.
    ///
    /// ```swift
    /// let mace = Item(name: "Mace", source: "XPHB", masteries: [Sourced(.sap, source: "XPHB")], ...)
    /// mace.printedEntries(using: baseItems)
    /// // "Mastery: Sap. If you hit a creature with this weapon, ..."
    /// ```
    ///
    /// An item may name text that it shares with others, which takes the place of its name here, with the properties of
    /// the item filled in. The name of text that isn't in `baseItems` is left as it is.
    ///
    /// ```swift
    /// let ring = Item(
    ///     name: "Ring of Cold Resistance",
    ///     damageResistances: [.damage(.cold)],
    ///     entries: ["{#itemEntry Ring of Resistance|DMG}"],
    ///     hasReferences: true,
    ///     ...
    /// )
    /// ring.printedEntries(using: baseItems)
    /// // "You have resistance to cold damage while wearing this ring..."
    /// ```
    ///
    /// The text of an item made from a ``MagicVariant`` may stand for a value of the item, such as `{=bonusWeapon}` for
    /// its bonus, which is filled in here too.
    ///
    /// - Parameters:
    ///   - baseItems: Rules for the types and properties of items, and text that items share, or `nil` to return only
    ///     what the item itself says.
    ///   - edition: Edition of the rules to describe armor with, or `nil` for the edition inferred from the item.
    ///   - locale: Locale to use for the text that the item doesn't have itself.
    /// - Returns: Entries to display.
    func printedEntries(
        using baseItems: BaseItems? = nil,
        edition: Edition? = nil,
        locale: Locale = .autoupdatingCurrent,
    ) -> [Entry] {
        let description = variableValues(locale: locale)
            .reduce(descriptionEntries(using: baseItems, locale: locale)) { entries, element in
                entries.map { $0.replacing(element.key, with: element.value) }
            }
        return description + armorEntries(edition: edition ?? self.edition, locale: locale) +
            rulesEntries(using: baseItems, locale: locale) + additionalEntries + itemEntries(locale: locale)
    }
}

private extension Item {
    /// Returns what it takes to wear the item, when it is armor that has a drawback.
    /// - Parameters:
    ///   - edition: Edition of the rules to describe it with.
    ///   - locale: Locale of the text.
    /// - Returns: Entries to display.
    func armorEntries(edition: Edition, locale: Locale) -> [Entry] {
        guard let armor else { return [] }

        var entries: [Entry] = []
        if armor.hasStealthDisadvantage {
            let disadvantage = switch edition {
            case .legacy:
                String(
                    localized: "The wearer has disadvantage on Dexterity ({@skill Stealth}) checks.",
                    bundle: .module,
                    locale: locale,
                )
            case .modern:
                String(
                    localized: "The wearer has {@variantrule Disadvantage|XPHB} on Dexterity ({@skill Stealth|XPHB}) checks.",
                    bundle: .module,
                    locale: locale,
                )
            }
            entries.append(.string(disadvantage))
        }
        if armor.category == .heavy, let strength = armor.strength?.formatted(.number.locale(locale)) {
            entries.append(.string(String(
                localized: "If the wearer has a Strength score lower than \(strength), their speed is reduced by 10 feet.",
                bundle: .module,
                locale: locale,
            )))
        }
        return entries
    }

    /// Returns the description of the item, with the text that it shares with others in place of its name.
    /// - Parameters:
    ///   - baseItems: Text that items share, or `nil` when it isn't known.
    ///   - locale: Locale to use for the properties of the item in that text.
    /// - Returns: Entries to display.
    func descriptionEntries(using baseItems: BaseItems?, locale: Locale) -> [Entry] {
        guard let baseItems, hasReferences else { return entries }

        return entries.flatMap { entry in
            // {#itemEntry Ring of Resistance|DMG}
            guard case let .string(string) = entry,
                  let match = string.wholeMatch(of: /\{#itemEntry (?<name>[^|}]+)(?:\|(?<source>[^}]+))?\}/),
                  let itemEntry = baseItems.entries.first(where: { itemEntry in
                      itemEntry.uid == UID(String(match.name), source: match.source.map(String.init) ?? "DMG")
                  })
            else { return [entry] }

            return filling(itemEntry.entries, locale: locale)
        }
    }

    /// Returns text that items share, with the values of this one filled in.
    /// - Parameters:
    ///   - entries: Text to fill in.
    ///   - locale: Locale of the values.
    /// - Returns: Entries to display.
    func filling(_ entries: [Entry], locale: Locale) -> [Entry] {
        let resistances = damageResistances.sorted().formatted(
            .list(memberStyle: .susceptible(case: .lowercased).locale(locale), type: .and).locale(locale),
        )
        var values: [String: String] = [
            // {{item.resist}}, {{getFullImmRes item.resist}}
            "{{item.resist}}": resistances,
            "{{getFullImmRes item.resist}}": resistances,
            // {{item.detail1}}, {{item.detail2}}
            "{{item.detail1}}": primaryDetail ?? "",
            "{{item.detail2}}": secondaryDetail ?? "",
            // {{item.reach}}, {{item.strength}}, {{item.dmg1}}
            "{{item.reach}}": reach?.formatted(.number.locale(locale)) ?? "",
            "{{item.strength}}": armor?.strength?.formatted(.number.locale(locale)) ?? "",
            "{{item.dmg1}}": damage?.roll?.formatted(.dice.locale(locale)) ?? "",
        ]
        for (name, value) in customProperties {
            // {{item.customProperties.elemental}}
            values["{{item.customProperties.\(name)}}"] = switch value {
            case let .string(string): string // Keep its markup, which is formatted with that of the text.
            case .boolean, .number: value.formatted(.customProperty.locale(locale))
            }
        }
        return values.reduce(entries) { entries, element in
            entries.map { $0.replacing(element.key, with: element.value) }
        }
    }

    /// Returns the items that this one stands for, unless its text already names them.
    /// - Parameter locale: Locale of the text.
    /// - Returns: Entries to display.
    func itemEntries(locale: Locale) -> [Entry] {
        guard !items.isEmpty, !hidesItems else { return [] }

        let introduction = String(
            localized: "Multiple variations of this item exist, as listed below:",
            bundle: .module,
            locale: locale,
        )
        return [.string(introduction), .list(.init(items: items.map { .string("{@item \($0.string)}") }))]
    }

    /// Returns the rules for the type and the properties of the item.
    /// - Parameters:
    ///   - baseItems: Rules for the types and properties of items, or `nil` when they aren't known.
    ///   - locale: Locale of the headings.
    /// - Returns: Entries to display.
    func rulesEntries(using baseItems: BaseItems?, locale: Locale) -> [Entry] {
        guard let baseItems else { return [] }

        let type = classification?.type
        let typeEntries = baseItems.types
            .filter { $0.type == type?.value && $0.source == type?.source }
            .flatMap(\.entries)
        let propertyEntries = (properties?.values.sorted() ?? []).flatMap { property in
            baseItems.properties
                .filter { $0.property == property.value && $0.source == property.source }
                .flatMap(\.entries)
        }
        let masteryEntries: [Entry] = masteries.sorted().flatMap { mastery in
            baseItems.masteries
                .filter { $0.name == mastery.value.rawValue && $0.source == mastery.source }
                .map { rules in
                    let name = String(localized: "Mastery: \(rules.name)", bundle: .module, locale: locale)
                    return .entries(.init(name: name, entries: rules.entries))
                }
        }
        let additions = baseItems.typeAdditions
            .filter { $0.appliesTo.uid == type?.uid }
            .flatMap(\.entries)
        return filling(typeEntries + propertyEntries, locale: locale) + masteryEntries + additions
    }

    /// Returns the values of the item that its text may stand for.
    /// - Parameter locale: Locale of the values.
    /// - Returns: Values, by the text that stands for each.
    func variableValues(locale: Locale) -> [String: String] {
        // {=bonusWeapon}
        var values = bonuses.reduce(into: [:]) { values, element in
            values["{=\(element.key.rawValue)}"] = element.value
                .formatted(.number.sign(strategy: .always()).locale(locale))
        }

        if let baseItem = classification?.baseItem {
            // {=baseName/a} {=baseName/l} is "an arrow", and {=baseName/at} begins a sentence with "An".
            //
            // Capitalization of English game term not localized.
            let name = baseItem.name.lowercased()
            let hasLeadingVowel = name.first.map { "aeiou".contains($0) } ?? false
            values["{=baseName}"] = baseItem.name
            values["{=baseName/l}"] = name
            values["{=baseName/a}"] = hasLeadingVowel ? "an" : "a"
            values["{=baseName/at}"] = hasLeadingVowel ? "An" : "A"
        }

        // {=dmgType}
        values["{=dmgType}"] = damage?.type.map { $0.formatted(.damage(case: .lowercased).locale(locale)) }
        return values
    }
}
