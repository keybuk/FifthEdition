//
//  KeyedDecodingContainer+Token.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation

extension KeyedDecodingContainer {
    /// Decodes the link to a token image, if present, from either of the keys that may hold it.
    /// - Parameters:
    ///   - key: The key that the link is associated with.
    ///   - urlKey: The key that older homebrew has the URL of the image under, which is used first.
    /// - Returns: Link to the image, or `nil` when both keys are absent.
    /// - Throws: `DecodingError` when the value is not a valid link.
    func decodeTokenHrefIfPresent(forKey key: Key, orURLForKey urlKey: Key) throws -> MediaHref? {
        // "tokenUrl": "https://example.com/token.webp"
        if let url = try decodeIfPresent(URL.self, forKey: urlKey) {
            .url(url)
        } else {
            try decodeIfPresent(MediaHref.self, forKey: key)
        }
    }
}
