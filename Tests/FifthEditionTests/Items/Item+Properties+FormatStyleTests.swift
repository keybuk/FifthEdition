//
//  Item+Properties+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemPropertiesFormatStyleTests {
    @Test
    func `Properties`() {
        let formatted = Item.Properties(
            range: .init(20, long: 60),
            values: [Sourced(.thrown), Sourced(.finesse), Sourced(.light)],
        ).formatted()
        #expect(formatted == "Finesse, Light, Thrown (Range 20/60)")
    }

    @Test
    func `Properties in lowercase`() {
        let formatted = Item.Properties(
            range: .init(80, long: 320),
            values: [Sourced(.ammunition), Sourced(.twoHanded)],
        ).formatted(.itemProperties(case: .lowercased))
        #expect(formatted == "ammunition (range 80/320), two-handed")
    }

    @Test
    func `Ammunition`() {
        let formatted = Item.Properties(
            ammunition: "arrow|xphb",
            range: .init(80, long: 320),
            values: [Sourced(.ammunition, source: "XPHB")],
        ).formatted()
        #expect(formatted == "Ammunition (Range 80/320; Arrow)")
    }

    @Test
    func `Ammunition of a firearm`() {
        let value = Item.Properties(
            range: .init(30, long: 90),
            values: [Sourced(.firearmAmmunition, source: "DMG"), Sourced(.finesse)],
        )
        let attributed = value.formatted(.itemProperties().attributed)
        #expect(String(attributed.characters) == "Ammunition (Range 30/90), Finesse")
        #expect(attributed.runs.first?.reference == .content(.itemProperty, name: "AF", source: "DMG"))
    }

    @Test
    func `Hidden ammunition`() {
        let formatted = Item.Properties(
            ammunition: "arrow|phb",
            range: .init(80, long: 320),
            values: [Sourced(.ammunition)],
        ).formatted(.itemProperties(ammunition: .hidden))
        #expect(formatted == "Ammunition (Range 80/320)")
    }

    @Test
    func `Versatile weapon`() {
        let formatted = Item.Properties(values: [Sourced(.versatile)], versatileDamage: .dice(.d10)).formatted()
        #expect(formatted == "Versatile (1d10)")
    }

    @Test
    func `Reload`() {
        let formatted = Item.Properties(reload: 6, values: [Sourced(.reload)])
            .formatted(.itemProperties(case: .lowercased))
        #expect(formatted == "reload (6 shots)")
    }

    @Test
    func `Property with a note`() {
        let formatted = Item.Properties(values: [Sourced(.twoHanded, note: "unless mounted")]).formatted()
        #expect(formatted == "Two-Handed (unless mounted)")
    }

    @Test
    func `Amounts that no property has`() {
        let formatted = Item.Properties(range: .init(30), versatileDamage: .dice(.d6)).formatted()
        #expect(formatted == "Range 30, alt. 1d6")
    }
}
