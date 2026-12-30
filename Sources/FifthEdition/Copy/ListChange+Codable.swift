//
//  ListChange+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension ListChange: Codable where Element: Codable, Element.Change: Codable {
    enum CodingKeys: String, CodingKey {
        case mode
        case replace
        case items
        case index
        case names
        case force
        case renames
        case prop
        case value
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
                        target = try .matching(Pattern(source, flags: flags))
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
        case "setProp" where container.contains(.prop):
            // {"mode": "setProp", "prop": "name", "value": "Bite"}
            throw DecodingError.dataCorruptedError(forKey: .prop,
                                                   in: container,
                                                   debugDescription: "Property of a list cannot be set")
        case "setProp":
            // {"mode": "setProp", "value": [...]}
            // {"mode": "setProp", "value": null}
            self = if try container.decodeNil(forKey: .value) {
                .removeAll
            } else {
                try .replaceAll(with: container.decode([Element].self, forKey: .value))
            }
        case "replaceName", "replaceTxt", "scalarAddDc", "scalarAddHit":
            // {"mode": "replaceTxt", "replace": "wolf", "with": "dog"}
            self = try .each(Element.Change(from: decoder))
        default:
            throw DecodingError.dataCorruptedError(forKey: .mode,
                                                   in: container,
                                                   debugDescription: "Unknown list change mode: \(mode)")
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .append(items, ifMissing):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(ifMissing ? "appendIfNotExistsArr" : "appendArr", forKey: .mode)
            try container.encode(items, forKey: .items)
        case .change:
            // A change to one item is written by the value that holds the list, as the item's own kind of change.
            let context = EncodingError.Context(codingPath: encoder.codingPath,
                                                debugDescription: "Change to one item cannot be encoded in a list")
            throw EncodingError.invalidValue(self, context)
        case let .each(change):
            try change.encode(to: encoder)
        case let .insert(items, index):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("insertArr", forKey: .mode)
            try container.encode(index, forKey: .index)
            try container.encode(items, forKey: .items)
        case let .remove(items, force):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("removeArr", forKey: .mode)
            try container.encode(items, forKey: .items)
            if force {
                try container.encode(true, forKey: .force)
            }
        case .removeAll:
            var container = encoder.singleValueContainer()
            try container.encode("remove")
        case let .removeNamed(names, force):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("removeArr", forKey: .mode)
            try container.encode(names, forKey: .names)
            if force {
                try container.encode(true, forKey: .force)
            }
        case let .rename(renames):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("renameArr", forKey: .mode)
            try container.encode(renames.sorted { $0.key < $1.key }.map { Rename(name: $0.key, newName: $0.value) },
                                 forKey: .renames)
        case let .replace(target, items, orAppend):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(orAppend ? "replaceOrAppendArr" : "replaceArr", forKey: .mode)
            switch target {
            case let .index(index):
                var targetContainer = container.nestedContainer(keyedBy: TargetCodingKeys.self, forKey: .replace)
                try targetContainer.encode(index, forKey: .index)
            case let .matching(pattern):
                var targetContainer = container.nestedContainer(keyedBy: TargetCodingKeys.self, forKey: .replace)
                try targetContainer.encode(pattern.source, forKey: .regex)
                if pattern.ignoresCase {
                    try targetContainer.encode("i", forKey: .flags)
                }
            case let .named(name):
                try container.encode(name, forKey: .replace)
            }
            try container.encode(items, forKey: .items)
        case let .replaceAll(items):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("setProp", forKey: .mode)
            try container.encode(items, forKey: .value)
        }
    }
}

private extension ListChange {
    /// Renaming of an item, holding its current and new names.
    struct Rename: Codable {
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
