//
//  SpellListItem+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import Foundation

extension SpellListItem: Codable {
    enum CodingKeys: String, CodingKey {
        // Group.
        case groupName
        case groupSource
        case spellSchools

        // Class, subclass, and choice within a subclass.
        case className
        case classSource
        case subclassName
        case subclassShortName
        case subclassSource
        case subSubclassName
        case subSubclassSource
    }

    public init(from decoder: any Decoder) throws {
        // "Shape Water|XGE", or "Fireball" from PHB
        if let string = try? decoder.singleValueContainer().decode(String.self) {
            self = .spell(UID(string: string) ?? UID(string, source: "PHB"))
            return
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        if container.contains(.groupName) {
            // {"groupName": "Dunamancy", "groupSource": "EGW", "spellSchools": ["T"]}
            self = try .group(
                UID(
                    container.decode(String.self, forKey: .groupName),
                    source: container.decode(String.self, forKey: .groupSource),
                ),
                schools: container.decodeIfPresent(
                    Set<SpellSchool>.self,
                    forKey: .spellSchools,
                    configuration: .tag,
                ) ?? [],
            )
            return
        }

        // {"className": "Wizard", "classSource": "PHB"}
        let characterClass = try UID(
            container.decode(String.self, forKey: .className),
            source: container.decode(String.self, forKey: .classSource),
        )
        guard container.contains(.subclassName) else {
            self = .characterClass(characterClass)
            return
        }

        // {..., "subclassName": "Circle of the Land", "subclassShortName": "Land", "subclassSource": "PHB"}
        let subclassName = try container.decode(String.self, forKey: .subclassName)
        let subclass = try Subclass.Identifier(
            container.decode(String.self, forKey: .subclassShortName),
            characterClass: characterClass,
            source: container.decode(String.self, forKey: .subclassSource),
        )
        guard container.contains(.subSubclassName) else {
            self = .subclass(subclass, name: subclassName)
            return
        }

        // {..., "subSubclassName": "Arctic", "subSubclassSource": "PHB"}
        self = try .subSubclass(
            UID(
                container.decode(String.self, forKey: .subSubclassName),
                source: container.decode(String.self, forKey: .subSubclassSource),
            ),
            subclass: subclass,
            subclassName: subclassName,
        )
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .characterClass(characterClass):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(characterClass)
        case let .group(group, schools):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(group.name, forKey: .groupName)
            try container.encode(group.source, forKey: .groupSource)
            try container.encodeIfPresent(!schools.isEmpty ? schools : nil, forKey: .spellSchools, configuration: .tag)
        case let .spell(spell):
            var container = encoder.singleValueContainer()
            try container.encode(spell)
        case let .subclass(subclass, name):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(subclass, name: name)
        case let .subSubclass(subSubclass, subclass, subclassName):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(subclass, name: subclassName)
            try container.encode(subSubclass.name, forKey: .subSubclassName)
            try container.encode(subSubclass.source, forKey: .subSubclassSource)
        }
    }
}

private extension KeyedEncodingContainer<SpellListItem.CodingKeys> {
    /// Encodes a class whose spells are on the list.
    /// - Parameter characterClass: Class to encode.
    /// - Throws: `EncodingError` when the class can't be encoded.
    mutating func encode(_ characterClass: UID) throws {
        try encode(characterClass.name, forKey: .className)
        try encode(characterClass.source, forKey: .classSource)
    }

    /// Encodes a subclass whose spells are on the list.
    /// - Parameters:
    ///   - subclass: Subclass to encode.
    ///   - name: Full name of the subclass.
    /// - Throws: `EncodingError` when the subclass can't be encoded.
    mutating func encode(_ subclass: Subclass.Identifier, name: String) throws {
        try encode(subclass.characterClass)
        try encode(name, forKey: .subclassName)
        try encode(subclass.shortName, forKey: .subclassShortName)
        try encode(subclass.source, forKey: .subclassSource)
    }
}
