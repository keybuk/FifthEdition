//
//  KeyedDecodingContainer+TokenTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation
import Testing
@testable import FifthEdition

struct KeyedDecodingContainerTokenTests {
    /// Value whose token image is decoded with
    /// ``Swift/KeyedDecodingContainer/decodeTokenHrefIfPresent(forKey:orURLForKey:)``.
    struct Value: Decodable {
        enum CodingKeys: String, CodingKey {
            case tokenUrl
            case tokenHref
        }

        var tokenHref: MediaHref?

        init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            tokenHref = try container.decodeTokenHrefIfPresent(forKey: .tokenHref, orURLForKey: .tokenUrl)
        }
    }

    /// Decodes the token image of a value.
    /// - Parameter json: Data of the value.
    /// - Returns: The decoded link.
    /// - Throws: Any error from decoding.
    static func decode(_ json: String) throws -> MediaHref? {
        try JSONDecoder().decode(Value.self, from: Data(json.utf8)).tokenHref
    }

    @Test
    func `Link`() throws {
        let tokenHref = try Self.decode("""
        {"tokenHref": {"type": "internal", "path": "bestiary/tokens/HB/Gremlin.webp"}}
        """)
        #expect(tokenHref == .path("bestiary/tokens/HB/Gremlin.webp"))
    }

    @Test
    func `URL alone`() throws {
        let tokenHref = try Self.decode("""
        {"tokenUrl": "https://example.com/gremlin.webp"}
        """)
        #expect(try tokenHref == .url(#require(URL(string: "https://example.com/gremlin.webp"))))
    }

    @Test
    func `URL is used before a link`() throws {
        let tokenHref = try Self.decode("""
        {
            "tokenUrl": "https://example.com/gremlin.webp",
            "tokenHref": {"type": "internal", "path": "bestiary/tokens/HB/Gremlin.webp"}
        }
        """)
        #expect(try tokenHref == .url(#require(URL(string: "https://example.com/gremlin.webp"))))
    }

    @Test
    func `Neither`() throws {
        #expect(try Self.decode("{}") == nil)
    }
}
