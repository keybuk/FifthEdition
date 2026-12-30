//
//  Item+Classification+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Item.Classification {
    /// Converts between ``Item/Classification`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Item.Classification(type: Sourced(.meleeWeapon), weaponCategory: .martial, baseItem: "Longsword|PHB")
    ///     .formatted(.itemClassification())
    /// // "Weapon (Longsword)"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// Item.Classification(kinds: [.wondrous])
        ///     .formatted(.itemClassification(case: .titleCased))
        /// // "Wondrous Item"
        ///
        /// Item.Classification(kinds: [.wondrous])
        ///     .formatted(.itemClassification(case: .sentence))
        /// // "Wondrous item"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word but the short ones such as "of", as in 2024 books.
            case titleCased

            /// Capitalize only the first word, as in 2014 books.
            case sentence
        }

        /// Which part of the classification to format.
        ///
        /// For example:
        /// ```swift
        /// Item.Classification(type: Sourced(.meleeWeapon), weaponCategory: .martial, baseItem: "Longsword|PHB")
        ///     .formatted(.itemClassification(part: .type))
        /// // "Weapon (Longsword)"
        ///
        /// Item.Classification(type: Sourced(.meleeWeapon), weaponCategory: .martial, baseItem: "Longsword|PHB")
        ///     .formatted(.itemClassification(part: .subtype))
        /// // "Martial Weapon, Melee Weapon"
        /// ```
        public enum Part: String, CaseIterable, Codable, Sendable {
            /// What the item is, as after its name.
            case type

            /// More about what a weapon is, as below its type.
            case subtype
        }

        /// How to capitalize the formatted value.
        public var `case`: Case

        /// Which part of the classification to format.
        public var part: Part

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the formatted value.
        ///   - part: Which part of the classification to format.
        ///   - locale: The locale of the format style.
        public init(case: Case = .titleCased, part: Part = .type, locale: Locale = .autoupdatingCurrent) {
            self.case = `case`
            self.part = part
            self.locale = locale
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var new = self
            new.locale = locale
            return new
        }
    }

    /// Returns a formatted value.
    func formatted() -> String {
        formatted(FormatStyle())
    }

    /// Returns a value formatted using the specified style.
    func formatted<S: Foundation.FormatStyle>(_ style: S) -> S.FormatOutput where S.FormatInput == Self {
        style.format(self)
    }
}

public extension Item.Classification.FormatStyle {
    /// Converts between ``Item/Classification`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Item.Classification.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Item.Classification) -> AttributedString {
            let names = style.names(of: value)
            let separator = AttributedString(localized: ", ", bundle: .module, locale: style.locale)
            var attributed = switch style.part {
            case .type: names.types.joined(separator: separator)
            case .subtype: names.subtypes.joined(separator: separator)
            }

            // Names are in lowercase until they are joined, since only the first of them is capitalized.
            // Capitalization of English game term not localized.
            if style.case == .sentence, let first = attributed.characters.first {
                let start = attributed.startIndex
                let end = attributed.index(afterCharacter: start)
                attributed.characters.replaceSubrange(start..<end, with: first.uppercased())
            }

            attributed.itemClassification = value
            return attributed
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var new = self
            new.style = style.locale(locale)
            return new
        }
    }

    /// Returns an equivalent attributed format style.
    var attributed: Attributed {
        Attributed(style: self)
    }

    /// Formats a value, using this style.
    func format(_ value: Item.Classification) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Item.Classification.FormatStyle {
    /// Returns a format style to format what kind of thing an item is.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    ///   - part: Which part of the classification to format.
    /// - Returns: Format style.
    static func itemClassification(case: Self.Case = .titleCased, part: Self.Part = .type) -> Self {
        Self(case: `case`, part: part)
    }
}

private extension Item.Classification.FormatStyle {
    /// Returns the names of a classification, in the order that they are printed.
    /// - Parameter value: Classification to name.
    /// - Returns: Names for the type of the item, and names for its subtype.
    func names(of value: Item.Classification) -> (types: [AttributedString], subtypes: [AttributedString]) {
        var types: [AttributedString] = []
        var subtypes: [AttributedString] = []
        let itemTypes = [value.type?.value, value.alternativeType?.value].compactMap(\.self)

        // Wondrous Item, or Wondrous Item (Tattoo)
        if value.kinds.contains(.wondrous) {
            types.append(name(
                "Wondrous Item",
                detail: value.kinds.contains(.tattoo) ? AttributedString("Tattoo") : nil,
            ))
        }
        if value.kinds.contains(.staff) { types.append(name("Staff")) }
        if value.kinds.contains(.ammunition), Set(itemTypes).isDisjoint(with: [.ammunition, .firearmAmmunition]) {
            types.append(name("Ammunition"))
        }

        if let age = value.age { subtypes.append(name(age.rawValue)) }

        // Weapon (Longsword)
        if let weaponCategory = value.weaponCategory {
            types.append(name("Weapon", detail: baseItemName(of: value)))
            subtypes.append(name("\(weaponCategory.rawValue) Weapon"))
        }
        // The Dungeon Master's Guide says that a staff can be used as a quarterstaff unless it says otherwise.
        if value.kinds.contains(.staff), !itemTypes.contains(.meleeWeapon) { subtypes.append(name("Melee Weapon")) }

        for itemType in itemTypes where itemType != .other {
            // The books don't tell the two kinds of ammunition apart by name.
            let typeName = itemType == .firearmAmmunition ? "Ammunition" : itemType.rawValue
            if typeName.hasSuffix("Weapon"), !types.isEmpty || !subtypes.isEmpty {
                subtypes.append(name(typeName))
            } else if itemType == .shield {
                // Armor (Shield)
                types.append(name("Armor", detail: AttributedString("Shield")))
            } else {
                // Medium Armor (Breastplate), but only once.
                let detail = value.weaponCategory == nil ? baseItemName(of: value) : nil
                types.append(name(typeName, detail: detail))
            }
        }

        if value.kinds.contains(.firearm) { subtypes.append(name("Firearm")) }
        // Poison (Ingested or Inhaled)
        if value.kinds.contains(.poison) {
            let poisonTypes = value.poisonTypes.sorted().map { AttributedString($0.rawValue) }
            types.append(name(
                "Poison",
                detail: poisonTypes.isEmpty ? nil : poisonTypes.formatted(.list(type: .or).locale(locale)),
            ))
        }

        return (types, subtypes)
    }

    /// Returns the name of the mundane item that a magic one is made from.
    /// - Parameter value: Classification of the item.
    /// - Returns: Name of the base item, which refers to it, or `nil` when there is none.
    func baseItemName(of value: Item.Classification) -> AttributedString? {
        guard let baseItem = value.baseItem else { return nil }

        var attributed = AttributedString(baseItem.name)
        attributed.reference = .content(.item, name: baseItem.name, source: baseItem.source)
        return attributed
    }

    /// Returns a name in the case of the format style.
    /// - Parameters:
    ///   - name: Name to format.
    ///   - detail: Text to follow the name in parentheses, or `nil` for none.
    /// - Returns: The formatted name.
    func name(_ name: String, detail: AttributedString? = nil) -> AttributedString {
        var attributed = AttributedString(name)
        if let detail {
            attributed += AttributedString(" ") + detail.formatted(.group(type: .parens))
        }

        // Capitalization of English game term not localized.
        return switch `case` {
        case .titleCased: attributed.titleCased
        case .sentence: attributed.lowercased()
        }
    }
}

private extension [AttributedString] {
    /// Returns the strings one after another.
    /// - Parameter separator: String to put between them.
    /// - Returns: The joined string.
    func joined(separator: AttributedString) -> AttributedString {
        dropFirst().reduce(first ?? AttributedString()) { $0 + separator + $1 }
    }
}
