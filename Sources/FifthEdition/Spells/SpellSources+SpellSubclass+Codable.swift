//
//  SpellSources+SpellSubclass+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension SpellSources.SpellSubclass: Codable {
    enum CodingKeys: String, CodingKey {
        case characterClass = "class"
        case subclass
    }

    /// Keys of the object that describes the subclass.
    enum SubclassCodingKeys: String, CodingKey {
        case name
        case shortName
        case source
        case choice = "subSubclass"
    }

    public init(from decoder: any Decoder) throws {
        // {"class": {"name": "Druid", "source": "PHB"}, "subclass": {"name": "Circle of the Land", ...}}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        characterClass = try container.decode(SpellSources.SpellClass.self, forKey: .characterClass)
        let subclassContainer = try container.nestedContainer(keyedBy: SubclassCodingKeys.self, forKey: .subclass)
        name = try subclassContainer.decode(String.self, forKey: .name)
        shortName = try subclassContainer.decode(String.self, forKey: .shortName)
        source = try subclassContainer.decode(String.self, forKey: .source)
        choice = try subclassContainer.decodeIfPresent(String.self, forKey: .choice)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(characterClass, forKey: .characterClass)
        var subclassContainer = container.nestedContainer(keyedBy: SubclassCodingKeys.self, forKey: .subclass)
        try subclassContainer.encode(name, forKey: .name)
        try subclassContainer.encode(shortName, forKey: .shortName)
        try subclassContainer.encode(source, forKey: .source)
        try subclassContainer.encodeIfPresent(choice, forKey: .choice)
    }
}
