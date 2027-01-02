//
//  TextChange+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension TextChange: Codable {
    enum CodingKeys: String, CodingKey {
        case mode
        case replace
        case replacement = "with"
        case flags
        case props
        case tagInsensitive
        case scalar
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let mode = try container.decode(String.self, forKey: .mode)
        switch mode {
        case "replaceName", "replaceTxt":
            // {"mode": "replaceName", "replace": "wolf", "with": "dog", "flags": "i"}
            // {"mode": "replaceTxt", "replace": "wolf", "with": "dog", "flags": "i", "props": [null, "entries"]}
            let source = try container.decode(String.self, forKey: .replace)
            let flags = try container.decodeIfPresent(String.self, forKey: .flags) ?? ""
            let pattern: Pattern
            do {
                pattern = try Pattern(source, flags: flags)
            } catch {
                throw DecodingError.dataCorruptedError(forKey: .replace,
                                                       in: container,
                                                       debugDescription: "Invalid regular expression: /\(source)/\(flags)")
            }

            // Without props, text is replaced in all but the name and labels; null stands for the value itself.
            let properties: Set<TextProperty> = if mode == "replaceName" {
                [.name]
            } else if let props = try container.decodeIfPresent([String?].self, forKey: .props) {
                try Set(props.map { prop in
                    switch prop {
                    case nil: .text
                    case "caption": .caption
                    case "colLabels": .columnLabels
                    case "entries": .entries
                    case "footerEntries": .footerEntries
                    case "headerEntries": .headerEntries
                    case "hpNote": .hitPointsNote
                    case "items": .items
                    case "locomotion": .locomotion
                    case "name": .name
                    case "speed": .speeds
                    case let prop?:
                        throw DecodingError.dataCorruptedError(forKey: .props,
                                                               in: container,
                                                               debugDescription: "Unknown text property: \(prop)")
                    }
                })
            } else {
                TextProperty.defaults
            }

            let replacement = try container.decode(String.self, forKey: .replacement)
            let isTagInsensitive = try container.decodeIfPresent(Bool.self, forKey: .tagInsensitive) ?? false
            self = .replace(Replacement(pattern, replacement: replacement, isTagInsensitive: isTagInsensitive),
                            in: properties)
        case "scalarAddDc":
            // {"mode": "scalarAddDc", "scalar": -2}
            self = try .addToDC(container.decode(Int.self, forKey: .scalar))
        case "scalarAddHit":
            // {"mode": "scalarAddHit", "scalar": -2}
            self = try .addToHit(container.decode(Int.self, forKey: .scalar))
        default:
            // Variables are filled when a copy applies its changes, so replaceVariables(_:) is never decoded.
            throw DecodingError.dataCorruptedError(forKey: .mode,
                                                   in: container,
                                                   debugDescription: "Unknown text change mode: \(mode)")
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .addToDC(scalar):
            try container.encode("scalarAddDc", forKey: .mode)
            try container.encode(scalar, forKey: .scalar)
        case let .addToHit(scalar):
            try container.encode("scalarAddHit", forKey: .mode)
            try container.encode(scalar, forKey: .scalar)
        case let .replace(replacement, properties):
            try container.encode(properties == [.name] ? "replaceName" : "replaceTxt", forKey: .mode)
            try container.encode(replacement.pattern.source, forKey: .replace)
            try container.encode(replacement.replacement, forKey: .replacement)
            if replacement.pattern.ignoresCase {
                try container.encode("i", forKey: .flags)
            }

            // Text in the default properties is replaced without props; null stands for the value itself.
            if properties != [.name], properties != TextProperty.defaults {
                let props: [String?] = TextProperty.allCases.filter(properties.contains).map { property in
                    switch property {
                    case .caption: "caption"
                    case .columnLabels: "colLabels"
                    case .entries: "entries"
                    case .footerEntries: "footerEntries"
                    case .headerEntries: "headerEntries"
                    case .hitPointsNote: "hpNote"
                    case .items: "items"
                    case .locomotion: "locomotion"
                    case .name: "name"
                    case .speeds: "speed"
                    case .text: nil
                    }
                }
                try container.encode(props, forKey: .props)
            }

            if replacement.isTagInsensitive {
                try container.encode(true, forKey: .tagInsensitive)
            }
        case .replaceVariables:
            // Variables are filled when a copy applies its changes, so there is nothing to write.
            let context = EncodingError.Context(codingPath: encoder.codingPath,
                                                debugDescription: "Variables are filled before encoding")
            throw EncodingError.invalidValue(self, context)
        }
    }
}
