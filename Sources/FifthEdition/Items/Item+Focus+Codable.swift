//
//  Item+Focus+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Item.Focus: Codable {
    public init(from decoder: any Decoder) throws {
        // Value is true, or an array of the names of classes.
        let container = try decoder.singleValueContainer()
        if (try? container.decode(Bool.self)) == true {
            self = .any
        } else {
            self = try .classes(container.decode(Set<String>.self))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .any: try container.encode(true)
        case let .classes(classes): try container.encode(classes)
        }
    }
}
