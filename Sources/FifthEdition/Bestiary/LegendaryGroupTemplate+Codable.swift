//
//  LegendaryGroupTemplate+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension LegendaryGroupTemplate: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case page
        case origin = "ref"
        case changes = "apply"

        /// Added by FifthEdition, and not part of the schema.
        case edition = "_edition"
    }

    enum ApplyCodingKeys: String, CodingKey {
        case changes = "_mod"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        origin = try container.decodeIfPresent(String.self, forKey: .origin)

        // apply holds the changes in _mod.
        let applyContainer = try container.nestedContainer(keyedBy: ApplyCodingKeys.self, forKey: .changes)
        changes = try applyContainer.decodeIfPresent(LegendaryGroup.Change.self, forKey: .changes) ?? .init()
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(origin, forKey: .origin)

        var applyContainer = container.nestedContainer(keyedBy: ApplyCodingKeys.self, forKey: .changes)
        try applyContainer.encode(changes, forKey: .changes)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
