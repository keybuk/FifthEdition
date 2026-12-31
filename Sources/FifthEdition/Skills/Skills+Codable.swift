//
//  Skills+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Foundation

extension Skills {
    enum CodingKeys: String, CodingKey {
        case skills = "skill"
        case meta = "_meta"
    }
}

extension Skills: DecodableWithConfiguration {
    /// Decodes the container, giving its content the edition of its source.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Edition of each source, for the content that doesn't say which it is for.
    /// - Throws: `DecodingError` when the data is not valid.
    public init(from decoder: any Decoder, configuration: SourceEditions) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        skills = try container.decodeContents(Skill.Rules.self, forKey: .skills, editions: configuration)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}
