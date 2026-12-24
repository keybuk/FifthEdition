//
//  CopyDecodableContainer.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

/// Container of content that may be copies of other content.
///
/// Decoding a container without a configuration leaves out the copies whose parents aren't in the container. Decoding
/// it with one resolves every copy, or throws an error that lists the parents that neither of them holds. A container
/// implements ``init(from:resolvingWith:)``, and has both of the initializers that decoders use from it.
protocol CopyDecodableContainer: Decodable, DecodableWithConfiguration {
    associatedtype DecodingConfiguration

    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied, or `nil` to leave out the copies whose parents
    ///     aren't in the container.
    /// - Throws: An error that lists what is missing, when `configuration` is not `nil` and lacks a parent or template,
    ///   and `DecodingError` when the data is not valid, or a copy leads back to itself.
    init(from decoder: any Decoder, resolvingWith configuration: DecodingConfiguration?) throws
}

extension CopyDecodableContainer {
    /// Decodes a container, resolving the copies whose parents it holds and leaving out the rest.
    /// - Parameter decoder: Decoder to read data from.
    /// - Throws: `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder) throws {
        try self.init(from: decoder, resolvingWith: nil)
    }

    /// Decodes a container, resolving every copy with parents from the container or the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied.
    /// - Throws: An error that lists what is missing, when a parent is in neither or a template is not in the
    ///   configuration, and `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: DecodingConfiguration) throws {
        try self.init(from: decoder, resolvingWith: configuration)
    }
}
