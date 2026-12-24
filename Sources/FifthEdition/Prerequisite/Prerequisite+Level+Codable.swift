//
//  Prerequisite+Level+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Prerequisite.Level: Codable {
    enum CodingKeys: String, CodingKey {
        case level
        case `class`
        case subclass
    }

    public init(from decoder: any Decoder) throws {
        // Value is an integer, or an object when the level is in a class.
        if let level = try? decoder.singleValueContainer().decode(Int.self) {
            self.level = level
            return
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        level = try container.decode(Int.self, forKey: .level)
        self.class = try container.decodeIfPresent(Class.self, forKey: .class)
        subclass = try container.decodeIfPresent(Class.self, forKey: .subclass)
    }

    public func encode(to encoder: any Encoder) throws {
        if self.class == nil, subclass == nil {
            var container = encoder.singleValueContainer()
            try container.encode(level)
        } else {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(level, forKey: .level)
            try container.encodeIfPresent(self.class, forKey: .class)
            try container.encodeIfPresent(subclass, forKey: .subclass)
        }
    }
}

extension Prerequisite.Level.Class: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case isVisible = "visible"
        case isVisibleInContent = "visibleStats"
        case isVisibleInList = "visibleList"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decodeIfPresent(String.self, forKey: .source)

        // visible is the same as both visibleStats and visibleList.
        if try container.decodeIfPresent(Bool.self, forKey: .isVisible) ?? false {
            visibility = [.content, .list]
        }
        if try container.decodeIfPresent(Bool.self, forKey: .isVisibleInContent) ?? false {
            visibility.insert(.content)
        }
        if try container.decodeIfPresent(Bool.self, forKey: .isVisibleInList) ?? false {
            visibility.insert(.list)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(source, forKey: .source)
        if visibility == [.content, .list] {
            try container.encode(true, forKey: .isVisible)
        } else if visibility == [.content] {
            try container.encode(true, forKey: .isVisibleInContent)
        } else if visibility == [.list] {
            try container.encode(true, forKey: .isVisibleInList)
        }
    }
}
