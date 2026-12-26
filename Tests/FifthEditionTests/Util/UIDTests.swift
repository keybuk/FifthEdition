//
//  UIDTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

import Testing
@testable import FifthEdition

struct UIDCodableTests {
    @Test
    func `UID codes as an object holding name and source`() throws {
        try testCodable(json: #"{"name": "Goblin", "source": "MM"}"#, value: UID("Goblin", source: "MM"))
    }
}

struct UIDTests {
    @Test
    func `init(string:) sets name and source`() {
        let uid = UID(string: "Longsword|PHB")
        #expect(uid?.name == "Longsword")
        #expect(uid?.source == "PHB")
    }

    @Test
    func `init(string:) returns nil if incorrectly formatted`() {
        let uid = UID(string: "wrong format")
        #expect(uid == nil)
    }

    @Test
    func `init(stringLiteral:) parses string as UID`() {
        let uid: UID = "Longsword|PHB"
        #expect(uid.name == "Longsword")
        #expect(uid.source == "PHB")
    }

    @Test
    func `string returns lowercased name and source`() {
        let uid = UID("Longsword", source: "PHB")
        #expect(uid.string == "longsword|phb")
    }

    @Test
    func `Equal ignoring case`() {
        #expect(UID("Longsword", source: "PHB") == UID("longsword", source: "phb"))
    }

    @Test
    func `Equal to lowercased string literal`() {
        #expect(UID("Blink Dog", source: "XMM") == "blink dog|xmm")
    }

    @Test
    func `Not equal with different name`() {
        #expect(UID("Longsword", source: "PHB") != UID("Shortsword", source: "PHB"))
    }

    @Test
    func `Not equal with different source`() {
        #expect(UID("Longsword", source: "PHB") != UID("Longsword", source: "XPHB"))
    }

    @Test
    func `Hashes the same ignoring case`() {
        #expect(UID("Longsword", source: "PHB").hashValue == UID("longsword", source: "phb").hashValue)
    }

    @Test
    func `uid returns the identifier itself`() {
        let uid = UID("Longsword", source: "PHB")
        #expect(uid.uid == uid)
    }
}
