//
//  ListChange+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension ListChange: Decodable where Element: Decodable, Element.Change: Decodable {
    enum CodingKeys: String, CodingKey {
        case mode
        case replace
        case items
        case index
        case names
        case force
        case renames
    }

    enum TargetCodingKeys: String, CodingKey {
        case index
        case regex
        case flags
    }

    public init(from decoder: any Decoder) throws {
        // The only change written as a string removes every item.
        if let value = try? decoder.singleValueContainer().decode(String.self) {
            guard value == "remove" else {
                throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath,
                                                        debugDescription: "Unknown list change: \(value)"))
            }
            self = .removeAll
            return
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        let force = try container.decodeIfPresent(Bool.self, forKey: .force) ?? false

        // Items may be written as a single item.
        let items: [Element] = if !container.contains(.items) {
            []
        } else if (try? container.nestedUnkeyedContainer(forKey: .items)) != nil {
            try container.decode([Element].self, forKey: .items)
        } else {
            try [container.decode(Element.self, forKey: .items)]
        }

        let mode = try container.decode(String.self, forKey: .mode)
        switch mode {
        case "appendArr", "appendIfNotExistsArr":
            // {"mode": "appendArr", "items": [...]}
            self = .append(items, ifMissing: mode == "appendIfNotExistsArr")
        case "insertArr":
            // {"mode": "insertArr", "index": 1, "items": [...]}
            self = try .insert(items, at: container.decode(Int.self, forKey: .index))
        case "prependArr":
            // {"mode": "prependArr", "items": [...]}
            self = .insert(items, at: 0)
        case "removeArr" where container.contains(.names):
            // {"mode": "removeArr", "names": ["Bite"], "force": true}
            let names: [String] = if (try? container.nestedUnkeyedContainer(forKey: .names)) != nil {
                try container.decode([String].self, forKey: .names)
            } else {
                try [container.decode(String.self, forKey: .names)]
            }
            self = .removeNamed(names, force: force)
        case "removeArr":
            // {"mode": "removeArr", "items": ["Bite"]}
            self = .remove(items, force: force)
        case "renameArr":
            // {"mode": "renameArr", "renames": [{"rename": "Bite", "with": "Gnaw"}]}
            let renames: [Rename] = if (try? container.nestedUnkeyedContainer(forKey: .renames)) != nil {
                try container.decode([Rename].self, forKey: .renames)
            } else {
                try [container.decode(Rename.self, forKey: .renames)]
            }
            self = .rename(Dictionary(renames.map { ($0.name, $0.newName) }) { _, last in last })
        case "replaceArr", "replaceOrAppendArr":
            // {"mode": "replaceArr", "replace": "Bite", "items": [...]}
            // {"mode": "replaceArr", "replace": {"index": 1}, "items": [...]}
            // {"mode": "replaceArr", "replace": {"regex": "^Bite", "flags": "i"}, "items": [...]}
            let target: Target
            if let name = try? container.decode(String.self, forKey: .replace) {
                target = .named(name)
            } else {
                let targetContainer = try container.nestedContainer(keyedBy: TargetCodingKeys.self, forKey: .replace)
                if let index = try targetContainer.decodeIfPresent(Int.self, forKey: .index) {
                    target = .index(index)
                } else {
                    let source = try targetContainer.decode(String.self, forKey: .regex)
                    let flags = try targetContainer.decodeIfPresent(String.self, forKey: .flags) ?? ""
                    do {
                        target = try .matching(TextPattern(source, flags: flags))
                    } catch {
                        throw DecodingError.dataCorruptedError(
                            forKey: .regex,
                            in: targetContainer,
                            debugDescription: "Invalid regular expression: /\(source)/\(flags)",
                        )
                    }
                }
            }
            self = .replace(target, with: items, orAppend: mode == "replaceOrAppendArr")
        case "replaceName", "replaceTxt", "scalarAddDc", "scalarAddHit":
            // {"mode": "replaceTxt", "replace": "wolf", "with": "dog"}
            self = try .each(Element.Change(from: decoder))
        default:
            throw DecodingError.dataCorruptedError(forKey: .mode,
                                                   in: container,
                                                   debugDescription: "Unknown list change mode: \(mode)")
        }
    }
}

private extension ListChange {
    /// Item of `renames`, an object holding the current and new names of an item.
    struct Rename: Decodable {
        enum CodingKeys: String, CodingKey {
            case name = "rename"
            case newName = "with"
        }

        /// Current name of the item.
        var name: String

        /// New name of the item.
        var newName: String
    }
}
