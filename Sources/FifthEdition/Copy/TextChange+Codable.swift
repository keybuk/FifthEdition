//
//  TextChange+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension TextChange: Decodable {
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
            let pattern: TextPattern
            do {
                pattern = try TextPattern(source, flags: flags)
            } catch {
                throw DecodingError.dataCorruptedError(forKey: .replace,
                                                       in: container,
                                                       debugDescription: "Invalid regular expression: /\(source)/\(flags)")
            }

            // Without props, text is replaced in all but the name; null stands for the value itself.
            let fields: Set<TextField> = if mode == "replaceName" {
                [.name]
            } else if let props = try container.decodeIfPresent([String?].self, forKey: .props) {
                try Set(props.map { prop in
                    switch prop {
                    case nil: .text
                    case "entries": .entries
                    case "footerEntries": .footerEntries
                    case "headerEntries": .headerEntries
                    case "name": .name
                    case let prop?:
                        throw DecodingError.dataCorruptedError(forKey: .props,
                                                               in: container,
                                                               debugDescription: "Unknown text field: \(prop)")
                    }
                })
            } else {
                TextField.defaults
            }

            let replacement = try container.decode(String.self, forKey: .replacement)
            let isTagInsensitive = try container.decodeIfPresent(Bool.self, forKey: .tagInsensitive) ?? false
            self = .replace(Replacement(pattern, replacement: replacement, isTagInsensitive: isTagInsensitive),
                            in: fields)
        case "scalarAddDc":
            // {"mode": "scalarAddDc", "scalar": -2}
            self = try .addToDC(container.decode(Int.self, forKey: .scalar))
        case "scalarAddHit":
            // {"mode": "scalarAddHit", "scalar": -2}
            self = try .addToHit(container.decode(Int.self, forKey: .scalar))
        default:
            throw DecodingError.dataCorruptedError(forKey: .mode,
                                                   in: container,
                                                   debugDescription: "Unknown text change mode: \(mode)")
        }
    }
}
