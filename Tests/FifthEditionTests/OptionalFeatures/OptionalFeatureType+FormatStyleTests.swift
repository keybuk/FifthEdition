//
//  OptionalFeatureType+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct OptionalFeatureTypeFormatStyleTests {
    @Test
    func `optionalFeatureType formats type`() {
        let formatted = OptionalFeatureType.battleMasterManeuver.formatted(.optionalFeatureType)
        #expect(formatted == "Maneuver, Battle Master")

        let attributed = OptionalFeatureType.battleMasterManeuver.formatted(.optionalFeatureType.attributed)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.optionalFeatureType == .battleMasterManeuver)
    }
}

struct OptionalFeatureTypeListFormatStyleTests {
    static let expectedValues: [(Set<OptionalFeatureType>, String)] = [
        ([], ""),
        ([.metamagic], "Metamagic"),
        ([.pactBoon, .metamagic], "Metamagic/Pact Boon"),
        ([.paladinFightingStyle], "Fighting Style; Paladin"),
        ([.paladinFightingStyle, .bardFightingStyle, .fighterFightingStyle], "Fighting Style; Bard/Fighter/Paladin"),
        ([.metamagic, .fighterFightingStyle], "Fighting Style; Fighter/Metamagic"),
    ]

    @Test(arguments: expectedValues)
    func `optionalFeatureTypes() formats types`(types: Set<OptionalFeatureType>, expected: String) {
        #expect(types.formatted(.optionalFeatureTypes()) == expected)
        #expect(String(types.formatted(.optionalFeatureTypes().attributed).characters) == expected)
    }
}
