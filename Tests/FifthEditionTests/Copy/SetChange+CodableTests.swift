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
    func `appendArr decodes as append(_:ifMissing:)`() throws {
        #expect(try Self.decode(#"{"mode": "appendArr", "items": ["cold", "fire"]}"#) == .append([.cold, .fire]))
    }

    @Test
    func `appendIfNotExistsArr decodes a single item as append(_:ifMissing:) if missing`() throws {
        #expect(try Self.decode(#"{"mode": "appendIfNotExistsArr", "items": "fire"}"#) ==
            .append([.fire], ifMissing: true))
    }

    @Test
    func `removeArr decodes as remove(_:force:)`() throws {
        #expect(try Self.decode(#"{"mode": "removeArr", "items": ["fire"], "force": true}"#) ==
            .remove([.fire], force: true))
    }

    @Test
    func `remove decodes as removeAll`() throws {
        #expect(try Self.decode(#""remove""#) == .removeAll)
    }

    @Test
    func `decoding with a configuration decodes the items with it`() throws {
        let json = #"{"mode": "appendArr", "items": "fire"}"#
        let change = try JSONDecoder().decode(SetChange<Susceptible>.self,
                                              from: Data(json.utf8),
                                              configuration: .damageResistance)
        #expect(change == .append([.damage(.fire)]))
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
