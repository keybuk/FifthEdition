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
    static func decode(_ json: String) throws -> ListChange<NamedItem> {
        try JSONDecoder().decode(ListChange<NamedItem>.self, from: Data(json.utf8))
    }

    @Test
    func `appendArr codes append(_:ifMissing:)`() throws {
        try testCodable(
            json: #"{"mode": "appendArr", "items": ["Bite", "Claw"]}"#,
            value: ListChange<NamedItem>.append(["Bite", "Claw"]),
        )
    }

    @Test
    func `appendArr decodes a single item`() throws {
        #expect(try Self.decode(#"{"mode": "appendArr", "items": "Bite"}"#) == .append(["Bite"]))
    }

    @Test
    func `appendIfNotExistsArr codes append(_:ifMissing:) if missing`() throws {
        try testCodable(
            json: #"{"mode": "appendIfNotExistsArr", "items": ["Bite"]}"#,
            value: ListChange<NamedItem>.append(["Bite"], ifMissing: true),
        )
    }

    @Test
    func `insertArr codes insert(_:at:)`() throws {
        try testCodable(
            json: #"{"mode": "insertArr", "index": 1000, "items": ["Bite"]}"#,
            value: ListChange<NamedItem>.insert(["Bite"], at: 1000),
        )
    }

    @Test
    func `prependArr decodes as insert(_:at:) at the start`() throws {
        #expect(try Self.decode(#"{"mode": "prependArr", "items": ["Bite"]}"#) == .insert(["Bite"], at: 0))
    }

    @Test
    func `removeArr with names codes removeNamed(_:force:)`() throws {
        try testCodable(
            json: #"{"mode": "removeArr", "names": ["Bite"], "force": true}"#,
            value: ListChange<NamedItem>.removeNamed(["Bite"], force: true),
        )
    }

    @Test
    func `removeArr decodes a single name`() throws {
        #expect(try Self.decode(#"{"mode": "removeArr", "names": "Bite"}"#) == .removeNamed(["Bite"]))
    }

    @Test
    func `removeArr with items codes remove(_:force:)`() throws {
        try testCodable(
            json: #"{"mode": "removeArr", "items": ["Bite"]}"#,
            value: ListChange<NamedItem>.remove(["Bite"]),
        )
    }

    @Test
    func `renameArr codes rename(_:)`() throws {
        try testCodable(
            json: #"{"mode": "renameArr", "renames": [{"rename": "Bite", "with": "Gnaw"}]}"#,
            value: ListChange<NamedItem>.rename(["Bite": "Gnaw"]),
        )
    }

    @Test
    func `renameArr decodes a single rename`() throws {
        let json = #"{"mode": "renameArr", "renames": {"rename": "Bite", "with": "Gnaw"}}"#
        #expect(try Self.decode(json) == .rename(["Bite": "Gnaw"]))
    }

    @Test
    func `replaceArr codes replace(_:with:orAppend:) of a name`() throws {
        try testCodable(
            json: #"{"mode": "replaceArr", "replace": "Bite", "items": ["Gnaw"]}"#,
            value: ListChange<NamedItem>.replace(.named("Bite"), with: ["Gnaw"]),
        )
    }

    @Test
    func `replaceArr codes replace(_:with:orAppend:) of an index`() throws {
        try testCodable(
            json: #"{"mode": "replaceArr", "replace": {"index": 1000}, "items": ["Gnaw"]}"#,
            value: ListChange<NamedItem>.replace(.index(1000), with: ["Gnaw"]),
        )
    }

    @Test
    func `replaceArr codes replace(_:with:orAppend:) of a pattern`() throws {
        try testCodable(
            json: #"{"mode": "replaceArr", "replace": {"regex": "^bite", "flags": "i"}, "items": ["Gnaw"]}"#,
            value: ListChange<NamedItem>.replace(.matching(Pattern("^bite", ignoresCase: true)), with: ["Gnaw"]),
        )
    }

    @Test
    func `replaceOrAppendArr codes replace(_:with:orAppend:) or append`() throws {
        try testCodable(
            json: #"{"mode": "replaceOrAppendArr", "replace": "Bite", "items": ["Gnaw"]}"#,
            value: ListChange<NamedItem>.replace(.named("Bite"), with: ["Gnaw"], orAppend: true),
        )
    }

    @Test
    func `replaceTxt codes each(_:)`() throws {
        try testCodable(
            json: #"{"mode": "replaceTxt", "replace": "wolf", "with": "dog"}"#,
            value: ListChange<NamedItem>.each(.replace(Replacement("wolf", replacement: "dog"))),
        )
    }

    @Test
    func `scalarAddHit codes each(_:)`() throws {
        try testCodable(
            json: #"{"mode": "scalarAddHit", "scalar": 2}"#,
            value: ListChange<NamedItem>.each(.addToHit(2)),
        )
    }

    @Test
    func `remove codes removeAll`() throws {
        try testCodable(json: #""remove""#, value: ListChange<NamedItem>.removeAll)
    }

    @Test
    func `setProp codes replaceAll(with:)`() throws {
        try testCodable(
            json: #"{"mode": "setProp", "value": ["Bite", "Claw"]}"#,
            value: ListChange<NamedItem>.replaceAll(with: ["Bite", "Claw"]),
        )
    }

    @Test
    func `setProp decodes a null value as removeAll`() throws {
        #expect(try Self.decode(#"{"mode": "setProp", "value": null}"#) == .removeAll)
    }

    @Test
    func `encoding throws on change(_:_:)`() {
        #expect(throws: EncodingError.self) {
            try JSONEncoder().encode(ListChange<NamedItem>.change(.named("Bite"), .addToHit(2)))
        }
    }

    @Test(arguments: [
        #""clear""#,
        #"{"mode": "scalarMultXp", "scalar": 2}"#,
        #"{"mode": "setProp"}"#,
        #"{"mode": "setProp", "prop": "name", "value": ["Bite"]}"#,
        #"{"mode": "replaceArr", "replace": {"regex": "(Bite"}, "items": ["Gnaw"]}"#,
    ])
    func `decoding throws on an unknown change or an invalid pattern`(json: String) {
        #expect(throws: DecodingError.self) {
            try Self.decode(json)
        }
    }
}
