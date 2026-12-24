//
//  VersionElementTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct VersionElementTests {
    /// Versions of some content, with what can be read of each before it is decoded.
    struct Versions: Decodable {
        var elements: [VersionElement]
        var uids: [UID]

        init(from decoder: any Decoder) throws {
            elements = try VersionElement.elements(from: decoder)
            uids = try elements.map { try $0.uid(in: "HB") }
        }
    }

    /// Decodes the versions of some content.
    /// - Parameter json: JSON of the content.
    /// - Returns: The decoded versions.
    /// - Throws: Any error from decoding.
    static func decode(_ json: String) throws -> Versions {
        try JSONDecoder().decode(Versions.self, from: Data(json.utf8))
    }

    @Test
    func `Content without versions`() throws {
        #expect(try Self.decode(#"{"name": "Elf"}"#).elements.isEmpty)
    }

    @Test
    func `Version has the source of its content unless it states one`() throws {
        let versions = try Self.decode(#"""
        {"_versions": [{"name": "Elf; Tall"}, {"name": "Elf; Short", "source": "XGE"}]}
        """#)
        #expect(versions.uids == [UID("Elf; Tall", source: "HB"), UID("Elf; Short", source: "XGE")])
    }

    @Test
    func `Abstract version has an element for each implementation`() throws {
        let versions = try Self.decode(#"""
        {"_versions": [{
            "_abstract": {"name": "Dragonborn ({{color}})", "source": "XPHB"},
            "_implementations": [
                {"_variables": {"color": "Black"}},
                {"_variables": {"color": "Blue"}},
                {"name": "Plain"}
            ]
        }]}
        """#)
        #expect(versions.uids == [
            UID("Dragonborn (Black)", source: "XPHB"),
            UID("Dragonborn (Blue)", source: "XPHB"),
            UID("Plain", source: "XPHB"),
        ])
    }

    @Test
    func `Element fills its placeholders`() throws {
        let versions = try Self.decode(#"""
        {"_versions": [{
            "_abstract": {"name": "Dragonborn ({{color}})"},
            "_implementations": [{"_variables": {"color": "Black", "damageType": "Acid"}}]
        }]}
        """#)
        let element = try #require(versions.elements.first)
        #expect(element.filling("{{color}} breathes {{damageType}}, not {{other}}.")
            == "Black breathes Acid, not {{other}}.")

        let text = try element.textChanges().reduce("{{color}} breathes {{damageType}}.") { try $0.applying($1) }
        #expect(text == "Black breathes Acid.")
    }

    @Test
    func `Variable that is a list fills nothing`() throws {
        let versions = try Self.decode(#"""
        {"_versions": [{
            "_abstract": {"name": "Dragonborn (Chromatic; {{color}})"},
            "_implementations": [{"_variables": {"color": "Black", "resist": ["acid"]}}]
        }]}
        """#)
        #expect(versions.elements.map(\.variables) == [["color": "Black"]])
    }
}
