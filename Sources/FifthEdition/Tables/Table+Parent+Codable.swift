//
//  Table+Parent+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension Table.Parent: Codable {
    enum CodingKeys: String, CodingKey {
        case entity = "prop"
        case uid
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        switch try container.decode(Entity.self, forKey: .entity) {
        // {"prop": "subclass", "uid": "Wild Magic|Barbarian|XPHB|HB"}
        case .subclass: self = try .subclass(container.decode(Subclass.Identifier.self, forKey: .uid))
        // {"prop": "class", "uid": "Barbarian|XPHB"}
        case let entity: self = try .content(entity, container.decode(UID.self, forKey: .uid))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .content(entity, uid):
            try container.encode(entity, forKey: .entity)
            try container.encode(uid, forKey: .uid)
        case let .subclass(identifier):
            try container.encode(Entity.subclass, forKey: .entity)
            try container.encode(identifier, forKey: .uid)
        }
    }
}
