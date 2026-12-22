//
//  ListChange+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ListChangeCodableTests {
    static func decode(_ json: String) throws -> ListChange<String> {
        try JSONDecoder().decode(ListChange<String>.self, from: Data(json.utf8))
    }

    @Test
    func `appendArr decodes as append(_:ifMissing:)`() throws {
        #expect(try Self.decode(#"{"mode": "appendArr", "items": ["Bite", "Claw"]}"#) == .append(["Bite", "Claw"]))
    }

    @Test
    func `appendArr decodes a single item`() throws {
        #expect(try Self.decode(#"{"mode": "appendArr", "items": "Bite"}"#) == .append(["Bite"]))
    }

    @Test
    func `appendIfNotExistsArr decodes as append(_:ifMissing:) if missing`() throws {
        #expect(try Self.decode(#"{"mode": "appendIfNotExistsArr", "items": ["Bite"]}"#) ==
            .append(["Bite"], ifMissing: true))
    }

    @Test
    func `insertArr decodes as insert(_:at:)`() throws {
        #expect(try Self.decode(#"{"mode": "insertArr", "index": 1000, "items": ["Bite"]}"#) ==
            .insert(["Bite"], at: 1000))
    }

    @Test
    func `prependArr decodes as insert(_:at:) at the start`() throws {
        #expect(try Self.decode(#"{"mode": "prependArr", "items": ["Bite"]}"#) == .insert(["Bite"], at: 0))
    }

    @Test
    func `removeArr with names decodes as removeNamed(_:force:)`() throws {
        #expect(try Self.decode(#"{"mode": "removeArr", "names": "Bite", "force": true}"#) ==
            .removeNamed(["Bite"], force: true))
    }

    @Test
    func `removeArr with items decodes as remove(_:force:)`() throws {
        #expect(try Self.decode(#"{"mode": "removeArr", "items": ["Bite"]}"#) == .remove(["Bite"]))
    }

    @Test
    func `renameArr decodes as rename(_:)`() throws {
        let json = #"{"mode": "renameArr", "renames": [{"rename": "Bite", "with": "Gnaw"}]}"#
        #expect(try Self.decode(json) == .rename(["Bite": "Gnaw"]))
    }

    @Test
    func `renameArr decodes a single rename`() throws {
        let json = #"{"mode": "renameArr", "renames": {"rename": "Bite", "with": "Gnaw"}}"#
        #expect(try Self.decode(json) == .rename(["Bite": "Gnaw"]))
    }

    @Test
    func `replaceArr decodes as replace(_:with:orAppend:) of a name`() throws {
        let json = #"{"mode": "replaceArr", "replace": "Bite", "items": ["Gnaw"]}"#
        #expect(try Self.decode(json) == .replace(.named("Bite"), with: ["Gnaw"]))
    }

    @Test
    func `replaceArr decodes as replace(_:with:orAppend:) of an index`() throws {
        let json = #"{"mode": "replaceArr", "replace": {"index": 1000}, "items": ["Gnaw"]}"#
        #expect(try Self.decode(json) == .replace(.index(1000), with: ["Gnaw"]))
    }

    @Test
    func `replaceArr decodes as replace(_:with:orAppend:) of a pattern`() throws {
        let json = #"{"mode": "replaceArr", "replace": {"regex": "^bite", "flags": "i"}, "items": ["Gnaw"]}"#
        #expect(try Self.decode(json) == .replace(.matching(TextPattern("^bite", ignoresCase: true)), with: ["Gnaw"]))
    }

    @Test
    func `replaceOrAppendArr decodes as replace(_:with:orAppend:) or append`() throws {
        let json = #"{"mode": "replaceOrAppendArr", "replace": "Bite", "items": ["Gnaw"]}"#
        #expect(try Self.decode(json) == .replace(.named("Bite"), with: ["Gnaw"], orAppend: true))
    }

    @Test
    func `replaceTxt decodes as each(_:)`() throws {
        let json = #"{"mode": "replaceTxt", "replace": "wolf", "with": "dog"}"#
        #expect(try Self.decode(json) == .each(.replace(Replacement("wolf", replacement: "dog"))))
    }

    @Test
    func `scalarAddHit decodes as each(_:)`() throws {
        #expect(try Self.decode(#"{"mode": "scalarAddHit", "scalar": 2}"#) == .each(.addToHit(2)))
    }

    @Test
    func `remove decodes as removeAll`() throws {
        #expect(try Self.decode(#""remove""#) == .removeAll)
    }

    @Test(arguments: [
        #""clear""#,
        #"{"mode": "scalarMultXp", "scalar": 2}"#,
        #"{"mode": "replaceArr", "replace": {"regex": "(Bite"}, "items": ["Gnaw"]}"#,
    ])
    func `decoding throws on an unknown change or an invalid pattern`(json: String) {
        #expect(throws: DecodingError.self) {
            try Self.decode(json)
        }
    }
}
