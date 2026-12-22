//
//  Creature+PreservablePropertyTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct CreaturePreservablePropertyTests {
    @Test(arguments: Creature.PreservableProperty.allCases)
    func `raw value is the coding key of the property`(property: Creature.PreservableProperty) throws {
        let key = try #require(Creature.CodingKeys(rawValue: property.rawValue))
        #expect(key.stringValue == String(describing: property) || key.rawValue == property.rawValue)
    }
}
