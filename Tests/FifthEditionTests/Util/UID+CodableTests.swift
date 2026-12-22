//
//  UID+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct UIDCodableTests {
    @Test
    func `UID codes as an object holding name and source`() throws {
        try testCodable(json: #"{"name": "Goblin", "source": "MM"}"#, value: UID("Goblin", source: "MM"))
    }
}
