//
//  Recipe+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension Recipe: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case alias
        case source
        case otherSources
        case referenceSources
        case page
        // TODO: brew fluff, foundryImg, foundryAdvice.
        case time
        case serves
        case makes
        case ingredients
        case equipment
        case instructions
        case cooksNotes = "noteCook"
        case type
        case diet
        case miscTags
        case allergenGroups
        case dishTypes
        case hasFluff
        case hasFluffImages
        case copy = "_copy"

        /// Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case edition = "_edition"
    }

    /// Keys of the times that lie between two others.
    private enum TimeCodingKeys: String, CodingKey {
        case min
        case max
    }

    public init(from decoder: any Decoder) throws {
        try self.init(from: decoder, startingFrom: nil)
    }

    /// Decodes what a recipe writes for itself.
    /// - Parameters:
    ///   - decoder: Decoder for the recipe.
    ///   - parent: Recipe that a copy starts from, or `nil` when the recipe is not a copy. The copy takes the
    ///     ingredients and instructions, which every recipe must have, from it.
    /// - Throws: `DecodingError` when the data is not valid.
    init(from decoder: any Decoder, startingFrom parent: Self?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        alias = try container.decodeIfPresent(Set<String>.self, forKey: .alias) ?? []
        source = try container.decode(String.self, forKey: .source)
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        if container.contains(.time) {
            // {"preparation": 10, "cooking": {"min": 30, "max": 45}}
            let timeContainer = try container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: .time)
            for key in timeContainer.allKeys {
                let type = TimeType(rawValue: key.stringValue)
                time[type] = if let minutes = try? timeContainer.decode(Int.self, forKey: key) {
                    minutes...minutes
                } else {
                    try timeContainer.nestedContainer(keyedBy: TimeCodingKeys.self, forKey: key)
                        .decodeRange(from: .min, to: .max)
                }
            }
        }
        serves = try container.decodeIfPresent(Servings.self, forKey: .serves)
        makes = try container.decodeIfPresent(Entry.self, forKey: .makes)
        ingredients = try container.decodeIfPresent([Entry].self, forKey: .ingredients)
            ?? parent?.ingredients
            ?? container.decode([Entry].self, forKey: .ingredients)
        equipment = try container.decodeIfPresent([Entry].self, forKey: .equipment) ?? []
        instructions = try container.decodeIfPresent([Entry].self, forKey: .instructions)
            ?? parent?.instructions
            ?? container.decode([Entry].self, forKey: .instructions)
        cooksNotes = try container.decodeIfPresent([Entry].self, forKey: .cooksNotes) ?? []
        type = try container.decodeIfPresent(String.self, forKey: .type)
        diet = try container.decodeIfPresent(Diet.self, forKey: .diet, configuration: .tag)
        miscTags = try container.decodeIfPresent(Set<MiscTag>.self, forKey: .miscTags) ?? []
        allergenGroups = try container.decodeIfPresent(Set<AllergenGroup>.self, forKey: .allergenGroups) ?? []
        dishTypes = try container.decodeIfPresent(Set<DishType>.self, forKey: .dishTypes) ?? []
        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
        copyOf = try container.decodeIfPresent(UID.self, forKey: .copyOf)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(!alias.isEmpty ? alias : nil, forKey: .alias)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(page, forKey: .page)
        if !time.isEmpty {
            var timeContainer = container.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: .time)
            for (type, minutes) in time {
                let key = DynamicCodingKey(type.rawValue)
                if minutes.count == 1 {
                    try timeContainer.encode(minutes.lowerBound, forKey: key)
                } else {
                    var rangeContainer = timeContainer.nestedContainer(keyedBy: TimeCodingKeys.self, forKey: key)
                    try rangeContainer.encodeRange(minutes, from: .min, to: .max)
                }
            }
        }
        try container.encodeIfPresent(serves, forKey: .serves)
        try container.encodeIfPresent(makes, forKey: .makes)
        try container.encode(ingredients, forKey: .ingredients)
        try container.encodeIfPresent(!equipment.isEmpty ? equipment : nil, forKey: .equipment)
        try container.encode(instructions, forKey: .instructions)
        try container.encodeIfPresent(!cooksNotes.isEmpty ? cooksNotes : nil, forKey: .cooksNotes)
        try container.encodeIfPresent(type, forKey: .type)
        try container.encodeIfPresent(diet, forKey: .diet, configuration: .tag)
        try container.encodeIfPresent(!miscTags.isEmpty ? miscTags : nil, forKey: .miscTags)
        try container.encodeIfPresent(!allergenGroups.isEmpty ? allergenGroups : nil, forKey: .allergenGroups)
        try container.encodeIfPresent(!dishTypes.isEmpty ? dishTypes : nil, forKey: .dishTypes)
        try container.encodeIfPresent(hasFluff ? true : nil, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages ? true : nil, forKey: .hasFluffImages)
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
