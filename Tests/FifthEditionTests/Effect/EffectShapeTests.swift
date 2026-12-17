//
//  EffectShapeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/19/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EffectShapeFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: EffectShape.allCases)
    func `effectShape() formats capitalized name`(shape: EffectShape) {
        let formatter = EffectShape.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(shape)
        #expect(formatted == shape.rawValue.capitalized(with: Self.locale))

        let attributed = formatter.attributed.format(shape)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.effectShape == shape)
    }

    @Test(arguments: EffectShape.allCases)
    func `effectShape() capitalizes name in English for other locales`(shape: EffectShape) {
        let formatter = EffectShape.FormatStyle().locale(Locale(identifier: "tr_TR"))
        let formatted = formatter.format(shape)
        #expect(formatted == shape.rawValue.capitalized)

        let attributed = formatter.attributed.format(shape)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.effectShape == shape)
    }

    @Test(arguments: EffectShape.allCases)
    func `effectShape(case:) formats lowercased name`(shape: EffectShape) {
        let formatter = EffectShape.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(shape)
        #expect(formatted == shape.rawValue)

        let attributed = formatter.attributed.format(shape)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.effectShape == shape)
    }

    @Test
    func `effectShape(case:) returns format style`() {
        #expect(EffectShape.cone.formatted(.effectShape()) == "Cone")
        #expect(EffectShape.cone.formatted(.effectShape(case: .lowercased)) == "cone")
    }
}
