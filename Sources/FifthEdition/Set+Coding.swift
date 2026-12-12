//
//  Set+Coding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation

/// Extend Set to support decoding elements with a configuration.
extension Set: @retroactive DecodableWithConfiguration
    where Element: DecodableWithConfiguration
{
    public init(from decoder: any Decoder, configuration: Element.DecodingConfiguration) throws {
        try self.init(Array(from: decoder, configuration: configuration))
    }
}

/// Extend Set to support encoding elements with a configuration.
extension Set: @retroactive EncodableWithConfiguration
    where Element: EncodableWithConfiguration
{
    public func encode(to encoder: any Encoder, configuration: Element.EncodingConfiguration) throws {
        try Array(self).encode(to: encoder, configuration: configuration)
    }
}
