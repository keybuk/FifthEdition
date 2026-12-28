//
//  UID+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct UIDCodableTests {
    @Test
    func `UID codes as a string holding name and source`() throws {
        try testCodable(json: #""goblin|mm""#, value: UID("Goblin", source: "MM"))
    }

    @Test
    func `Decodes an object holding name and source`() throws {
        let json = Data(#"{"name": "Goblin", "source": "MM"}"#.utf8)
        let uid = try JSONDecoder().decode(UID.self, from: json)
        #expect(uid.name == "Goblin")
        #expect(uid.source == "MM")
    }

    @Test
    func `Decodes an array of strings and objects`() throws {
        let json = #"["Goblin|MM", {"name": "Orc", "source": "MM"}]"#
        let uids = try JSONDecoder().decode([UID].self, from: Data(json.utf8))
        #expect(uids == ["Goblin|MM", "Orc|MM"])
    }

    @Test
    func `Throws for a string without a source`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(UID.self, from: Data(#""Goblin""#.utf8))
        }
    }

    @Test
    func `Throws for an object without a source`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(UID.self, from: Data(#"{"name": "Goblin"}"#.utf8))
        }
    }
}

struct UIDDecodableWithConfigurationTests {
    @Test
    func `Uses the default source for a string without one`() throws {
        let json = Data(#""Goblin""#.utf8)
        let uid = try JSONDecoder().decode(UID.self, from: json, configuration: .defaultSource("MM"))
        #expect(uid.name == "Goblin")
        #expect(uid.source == "MM")
    }

    @Test
    func `Keeps the source that a string or object names`() throws {
        let json = #"["Goblin|XMM", {"name": "Orc", "source": "VGM"}, "Kobold"]"#
        let uids = try JSONDecoder().decode([UID].self, from: Data(json.utf8), configuration: .defaultSource("MM"))
        #expect(uids == ["Goblin|XMM", "Orc|VGM", "Kobold|MM"])
    }

    @Test
    func `Throws for a value that is not a string or object`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(UID.self, from: Data("1".utf8), configuration: .defaultSource("MM"))
        }
    }
}

struct UIDEncodableWithConfigurationTests {
    @Test
    func `Encodes as an object holding name and source`() throws {
        let data = try JSONEncoder().encode(UID("Goblin", source: "MM"), configuration: .object)
        let object = try JSONDecoder().decode([String: String].self, from: data)
        #expect(object == ["name": "Goblin", "source": "MM"])
    }
}
