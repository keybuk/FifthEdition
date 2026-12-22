//
//  KeyedDecodingContainer+NilTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct KeyedDecodingContainerNilTests {
    /// Value whose `value` key is read with ``Swift/KeyedDecodingContainer/decodeNilIfPresent(forKey:)``.
    struct Value: Decodable {
        /// Coding keys of the value.
        enum CodingKeys: String, CodingKey {
            case value
        }

        /// Whether `value` is present and `null`.
        var isNil: Bool

        init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            isNil = try container.decodeNilIfPresent(forKey: .value)
        }
    }

    @Test(arguments: [
        (#"{"value": null}"#, true),
        (#"{"value": 1000}"#, false),
        ("{}", false),
    ])
    func `decodeNilIfPresent(forKey:) is true only for null`(json: String, isNil: Bool) throws {
        #expect(try JSONDecoder().decode(Value.self, from: Data(json.utf8)).isNil == isNil)
    }
}
