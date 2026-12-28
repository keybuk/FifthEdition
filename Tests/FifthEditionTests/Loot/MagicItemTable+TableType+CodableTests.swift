//
//  MagicItemTable+TableType+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct MagicItemTableTypeCodableTests {
    @Test(arguments: [
        ("A", .lettered(.a)),
        ("I", .lettered(.i)),
        ("arcana.common", .themed(.arcana, .common)),
        ("relics.very rare", .themed(.relics, .veryRare)),
        ("byLevel.11-16", .levels(11...16)),
    ] as [(String, MagicItemTable.TableType)])
    func `Type is coded as a string`(string: String, type: MagicItemTable.TableType) throws {
        try testCodable(json: "\"\(string)\"", value: type)
    }

    @Test(arguments: ["", "J", "randomByLevel", "arcana", "arcana.", "gadgets.rare", "byLevel.4", "byLevel.4-1"])
    func `Unknown type throws`(string: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(MagicItemTable.TableType.self, from: Data("\"\(string)\"".utf8))
        }
    }
}
