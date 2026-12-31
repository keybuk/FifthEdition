//
//  Tables+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Foundation

extension Tables {
    enum CodingKeys: String, CodingKey {
        case tables = "table"
        case meta = "_meta"
    }
}

extension Tables: DecodableWithConfiguration {
    /// Decodes the container, giving its content the edition of its source.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Edition of each source, for the content that doesn't say which it is for.
    /// - Throws: `DecodingError` when the data is not valid.
    public init(from decoder: any Decoder, configuration: SourceEditions) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        tables = try container.decodeContents(Table.self, forKey: .tables, editions: configuration)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
