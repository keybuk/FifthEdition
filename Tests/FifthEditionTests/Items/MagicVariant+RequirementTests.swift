//
//  MagicVariant+RequirementTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct MagicVariantRequirementTests {
    private static let longsword = Item(
        name: "Longsword",
        source: "PHB",
        classification: .init(type: Sourced(.meleeWeapon), weaponCategory: .martial, kinds: [.sword, .weapon]),
        damage: .init(roll: .dice(.d8), type: .slashing),
        properties: .init(values: [Sourced(.versatile)]),
    )

    @Test(arguments: [
        MagicVariant.Requirement(),
        .init(names: ["Longsword", "Rapier"]),
        .init(source: "PHB", type: Sourced(.meleeWeapon)),
        .init(weaponCategory: .martial, kinds: [.sword]),
        .init(properties: [Sourced(.finesse), Sourced(.versatile, note: "sometimes")]),
        .init(damageType: .slashing),
    ])
    func `Item that meets the requirement`(requirement: MagicVariant.Requirement) {
        #expect(requirement.isMet(by: Self.longsword))
    }

    @Test(arguments: [
        MagicVariant.Requirement(names: ["Rapier"]),
        .init(source: "XPHB"),
        .init(type: Sourced(.meleeWeapon, source: "XPHB")),
        .init(weaponCategory: .simple, kinds: [.sword]),
        .init(properties: [Sourced(.finesse)]),
        .init(damageType: .piercing),
        .init(focusType: .arcane),
        .init(kinds: [.axe, .weapon]),
    ])
    func `Item that doesn't meet the requirement`(requirement: MagicVariant.Requirement) {
        #expect(!requirement.isMet(by: Self.longsword))
    }
}
