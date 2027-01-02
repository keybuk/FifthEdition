//
//  CodingTestHelpers.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/25.
//

import Foundation
import Testing
@testable import FifthEdition

func testCodable<Value: Equatable & Codable>(json: String,
                                             value expectedValue: Value,
                                             encodedJson expectedJson: String? = nil,
                                             sourceLocation: SourceLocation = #_sourceLocation)
    throws
{
    let value = try JSONDecoder().decode(Value.self, from: json.data(using: .utf8)!)
    #expect(value == expectedValue, sourceLocation: sourceLocation)

    let encodedJson = try String(data: JSONEncoder().encode(expectedValue), encoding: .utf8)!
    Attachment.record(encodedJson, named: "Encoded JSON")

    // Compare the output with the input deterministically, by normalizing both.
    let normalizedEncodedJson = try normalizedJSON(encodedJson)
    let normalizedExpectedJson = try normalizedJSON(expectedJson ?? json)
    #expect(normalizedEncodedJson == normalizedExpectedJson, sourceLocation: sourceLocation)

    // The normalized comparison ignores the order of arrays, so also decode the encoded value, and make sure it
    // stayed the same.
    let decodedValue = try JSONDecoder().decode(Value.self, from: encodedJson.data(using: .utf8)!)
    #expect(decodedValue == expectedValue, sourceLocation: sourceLocation)
}

func testCodable<Value: Equatable & CodableWithConfiguration>(json: String,
                                                              value expectedValue: Value,
                                                              encodedJson expectedJson: String? = nil,
                                                              configuration: Value.DecodingConfiguration,
                                                              sourceLocation: SourceLocation = #_sourceLocation)
    throws
    where Value.DecodingConfiguration == Value.EncodingConfiguration
{
    let value = try JSONDecoder().decode(Value.self, from: json.data(using: .utf8)!, configuration: configuration)
    #expect(value == expectedValue, sourceLocation: sourceLocation)

    let encodedJson = try String(data: JSONEncoder().encode(expectedValue, configuration: configuration),
                                 encoding: .utf8)!
    Attachment.record(encodedJson, named: "Encoded JSON")

    // Compare the output with the input deterministically, by normalizing both.
    let normalizedEncodedJson = try normalizedJSON(encodedJson)
    let normalizedExpectedJson = try normalizedJSON(expectedJson ?? json)
    #expect(normalizedEncodedJson == normalizedExpectedJson, sourceLocation: sourceLocation)

    // The normalized comparison ignores the order of arrays, so also decode the encoded value, and make sure it
    // stayed the same.
    let decodedValue = try JSONDecoder().decode(Value.self,
                                                from: encodedJson.data(using: .utf8)!,
                                                configuration: configuration)
    #expect(decodedValue == expectedValue, sourceLocation: sourceLocation)
}

/// Tests decoding and encoding a container, whose content is left without the edition of its source.
func testCodable(
    json: String,
    value expectedValue: some PublishedContentContainer & Equatable & Encodable,
    encodedJson expectedJson: String? = nil,
    sourceLocation: SourceLocation = #_sourceLocation,
) throws {
    try testCodable(
        json: json,
        value: expectedValue,
        encodedJson: expectedJson,
        decodingConfiguration: [:],
        sourceLocation: sourceLocation,
    )
}

/// Tests decoding and encoding a container whose copies all have their parents in it.
///
/// This is disfavored because ``Homebrew`` can also be decoded without a configuration, and its tests do that.
@_disfavoredOverload
func testCodable<Container: CopyableContentContainer & Equatable & Encodable>(
    json: String,
    value expectedValue: Container,
    encodedJson expectedJson: String? = nil,
    sourceLocation: SourceLocation = #_sourceLocation,
) throws {
    try testCodable(
        json: json,
        value: expectedValue,
        encodedJson: expectedJson,
        decodingConfiguration: Container.emptyConfiguration(editions: [:]),
        sourceLocation: sourceLocation,
    )
}

/// Tests decoding a value with a configuration, and encoding it without one.
func testCodable<Value: DecodableWithConfiguration & Equatable & Encodable>(
    json: String,
    value expectedValue: Value,
    encodedJson expectedJson: String? = nil,
    decodingConfiguration: Value.DecodingConfiguration,
    sourceLocation: SourceLocation = #_sourceLocation,
) throws {
    let value = try JSONDecoder().decode(Value.self, from: Data(json.utf8), configuration: decodingConfiguration)
    #expect(value == expectedValue, sourceLocation: sourceLocation)

    let encoded = try JSONEncoder().encode(expectedValue)
    let encodedJson = String(decoding: encoded, as: UTF8.self)
    Attachment.record(encodedJson, named: "Encoded JSON")
    #expect(
        try normalizedJSON(encodedJson) == normalizedJSON(expectedJson ?? json),
        sourceLocation: sourceLocation,
    )

    // The normalized comparison ignores the order of arrays, so also decode the encoded value.
    let decodedValue = try JSONDecoder().decode(Value.self, from: encoded, configuration: decodingConfiguration)
    #expect(decodedValue == expectedValue, sourceLocation: sourceLocation)
}

/// Returns a normalized form of a JSON string for comparison.
///
/// JSONEncoder isn't deterministic when dealing with Set<>, and doesn't keep the order of keys, so both the members
/// of objects and the elements of arrays are sorted.
private func normalizedJSON(_ json: String) throws -> String {
    try normalizedJSON(object: JSONSerialization.jsonObject(with: json.data(using: .utf8)!, options: .fragmentsAllowed))
}

private func normalizedJSON(object: Any) throws -> String {
    switch object {
    case let dictionary as [String: Any]:
        let members = try dictionary.map { key, value in
            try "\(normalizedJSON(object: key)):\(normalizedJSON(object: value))"
        }
        return "{\(members.sorted().joined(separator: ","))}"
    case let array as [Any]:
        return try "[\(array.map(normalizedJSON(object:)).sorted().joined(separator: ","))]"
    default:
        let data = try JSONSerialization.data(withJSONObject: object, options: .fragmentsAllowed)
        return String(data: data, encoding: .utf8)!
    }
}
