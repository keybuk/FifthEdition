//
//  Entry+Text.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

public extension Entry {
    /// Whether the entry is text.
    ///
    /// Strings, integers, bonuses, dice, links, and ingredients, inline entries and attacks made only of those are
    /// text, which `AttributedString(entry:locale:)` formats. Any other entry, such as a list or a table, is not.
    var isText: Bool {
        switch self {
        case .bonus, .bonusSpeed, .dice, .integer, .link, .string: true
        case let .attack(attack): attack.text.isText
        case let .ingredient(ingredient): ingredient.entry.isText
        case let .inline(block), let .inlineBlock(block): block.entries.allSatisfy(\.isText)
        default: false
        }
    }
}

extension Entry.Attack {
    /// Text of the attack on one line, as the attacks of a creature are written.
    ///
    /// ```swift
    /// Entry.Attack(attackType: .ranged, attackEntries: ["{@hit 6} to hit."], hitEntries: ["16 piercing damage."])
    ///     .text
    /// // "Ranged Weapon Attack: +6 to hit. Hit: 16 piercing damage."
    /// ```
    var text: Entry {
        let kind: Entry = .string("{@atk \(attackType.rawValue.lowercased())} ")
        return .inline(.init(entries: [kind] + attackEntries + [" {@h}"] + hitEntries))
    }
}
