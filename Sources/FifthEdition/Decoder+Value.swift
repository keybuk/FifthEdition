//
//  Decoder+Value.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension Decoder {
    /// Decodes a value that is coded with the keys of the content that has it.
    /// - Parameters:
    ///   - type: Type of the value.
    ///   - empty: Value that content with none of the keys has.
    /// - Returns: The value, or `nil` when the content has none of the keys.
    /// - Throws: `DecodingError` when one of the keys isn't valid.
    func decodeValue<Value: Decodable & Equatable>(_: Value.Type, unless empty: Value) throws -> Value? {
        let value = try Value(from: self)
        return value != empty ? value : nil
    }
}
