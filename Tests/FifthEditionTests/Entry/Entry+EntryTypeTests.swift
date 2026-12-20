//
//  Entry+EntryTypeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryTypeTests {
    static let expectedValues: [(Entry.EntryType, String)] = [
        (.section, "section"),
        (.entries, "entries"),
        (.homebrew, "homebrew"),
        (.quote, "quote"),
        (.inline, "inline"),
        (.inlineBlock, "inlineBlock"),
        (.options, "options"),
        (.tableGroup, "tableGroup"),
        (.table, "table"),
        (.tableRow, "row"),
        (.tableCell, "cell"),
        (.list, "list"),
        (.bonus, "bonus"),
        (.bonusSpeed, "bonusSpeed"),
        (.dice, "dice"),
        (.abilityDc, "abilityDc"),
        (.abilityAttackMod, "abilityAttackMod"),
        (.abilityGeneric, "abilityGeneric"),
        (.link, "link"),
        (.optFeature, "optfeature"),
        (.inset, "inset"),
        (.insetReadaloud, "insetReadaloud"),
        (.variant, "variant"),
        (.variantInner, "variantInner"),
        (.variantSub, "variantSub"),
        (.item, "item"),
        (.itemSub, "itemSub"),
        (.itemSpell, "itemSpell"),
        (.image, "image"),
        (.gallery, "gallery"),
        (.actions, "actions"),
        (.attack, "attack"),
        (.statblockInline, "statblockInline"),
        (.statblock, "statblock"),
        (.refClassFeature, "refClassFeature"),
        (.refSubclassFeature, "refSubclassFeature"),
        (.refOptionalFeature, "refOptionalfeature"),
        (.refFeat, "refFeat"),
        (.hr, "hr"),
        (.spellcasting, "spellcasting"),
        (.flowchart, "flowchart"),
        (.flowBlock, "flowBlock"),
        (.ingredient, "ingredient"),
        (.wrapper, "wrapper"),
    ]

    @Test(arguments: expectedValues)
    func `Raw value`(type: Entry.EntryType, rawValue: String) {
        #expect(type.rawValue == rawValue)
        #expect(Entry.EntryType(rawValue: rawValue) == type)
    }

    @Test
    func `All cases have expected values`() {
        #expect(Entry.EntryType.allCases.count == Self.expectedValues.count)
    }

    @Test(arguments: Entry.EntryType.allCases)
    func `Encoded as raw value`(type: Entry.EntryType) throws {
        try testCodable(
            json: """
            "\(type.rawValue)"
            """,
            value: type,
        )
    }
}
