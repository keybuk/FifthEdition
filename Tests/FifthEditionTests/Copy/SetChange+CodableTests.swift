//
//  SetChange+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SetChangeCodableTests {
    static func decode(_ json: String) throws -> SetChange<Damage> {
        try JSONDecoder().decode(SetChange<Damage>.self, from: Data(json.utf8))
    }

    @Test
    func `appendArr codes append(_:ifMissing:)`() throws {
        try testCodable(
            json: #"{"mode": "appendArr", "items": ["cold", "fire"]}"#,
            value: SetChange<Damage>.append([.cold, .fire]),
        )
    }

    @Test
    func `appendIfNotExistsArr decodes a single item as append(_:ifMissing:) if missing`() throws {
        #expect(try Self.decode(#"{"mode": "appendIfNotExistsArr", "items": "fire"}"#) ==
            .append([.fire], ifMissing: true))
    }

    @Test
    func `removeArr codes remove(_:force:)`() throws {
        try testCodable(
            json: #"{"mode": "removeArr", "items": ["fire"], "force": true}"#,
            value: SetChange<Damage>.remove([.fire], force: true),
        )
    }

    @Test
    func `remove codes removeAll`() throws {
        try testCodable(json: #""remove""#, value: SetChange<Damage>.removeAll)
    }

    @Test
    func `coding with a configuration codes the items with it`() throws {
        try testCodable(json: #"{"mode": "appendArr", "items": ["fire"]}"#,
                        value: SetChange<Susceptible>.append([.damage(.fire)]),
                        configuration: .damageResistance)
    }

    @Test(arguments: [
        #""clear""#,
        #"{"mode": "renameArr", "renames": []}"#,
        #"{"mode": "appendArr"}"#,
    ])
    func `decoding throws on an unknown change or missing items`(json: String) {
        #expect(throws: DecodingError.self) {
            try Self.decode(json)
        }
    }
}
