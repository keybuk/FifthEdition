//
//  KeyedEncodingContainer+UID.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension KeyedEncodingContainer {
    /// Encodes the identifiers of a list of content, unless there are none.
    /// - Parameters:
    ///   - uids: The identifiers.
    ///   - key: Key of the identifiers.
    /// - Throws: `EncodingError` when the identifiers can't be encoded.
    mutating func encodeUIDsIfPresent(_ uids: some Collection<UID>, forKey key: Key) throws {
        if !uids.isEmpty {
            try encode(uids.map(\.string), forKey: key)
        }
    }
}
