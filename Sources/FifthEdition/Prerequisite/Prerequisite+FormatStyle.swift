//
//  Prerequisite+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension Prerequisite {
    /// Converts between ``Prerequisite`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Prerequisite(level: 4, abilities: [[.strength: 13], [.dexterity: 13]])
    ///     .formatted(.prerequisite())
    /// // "Level 4+, Strength or Dexterity 13+"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the names of content.
        ///
        /// For example:
        /// ```swift
        /// Prerequisite(feats: [.init("spellfire spark|FRHoF")])
        ///     .formatted(.prerequisite(case: .titleCased))
        /// // "Spellfire Spark"
        ///
        /// Prerequisite(feats: [.init("spellfire spark|FRHoF")])
        ///     .formatted(.prerequisite(case: .lowercased))
        /// // "spellfire spark"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word but the short ones such as "of", as in 2024 books.
            case titleCased

            /// Write names as they are in the middle of a sentence, as in 2014 books.
            case lowercased
        }

        /// Whether to say what kind of thing a species or feature is.
        ///
        /// For example:
        /// ```swift
        /// Prerequisite(species: [.init("elf")])
        ///     .formatted(.prerequisite(kind: .shown))
        /// // "Elf Species"
        ///
        /// Prerequisite(species: [.init("elf")])
        ///     .formatted(.prerequisite(kind: .hidden))
        /// // "Elf"
        /// ```
        public enum Kind: String, CaseIterable, Codable, Sendable {
            /// Say what kind of thing it is, as in 2024 books.
            case shown

            /// Leave it out, as in 2014 books.
            case hidden
        }

        /// How to write the number of a level.
        ///
        /// For example:
        /// ```swift
        /// Prerequisite(level: 4)
        ///     .formatted(.prerequisite(level: .cardinal))
        /// // "Level 4+"
        ///
        /// Prerequisite(level: 4)
        ///     .formatted(.prerequisite(level: .ordinal))
        /// // "4th level"
        /// ```
        public enum Level: String, CaseIterable, Codable, Sendable {
            /// Use a cardinal number after the word, as in 2024 books.
            case cardinal

            /// Use an ordinal number before the word, as in 2014 books.
            case ordinal
        }

        /// How to write that an ability score may be higher.
        ///
        /// For example:
        /// ```swift
        /// Prerequisite(abilities: [[.strength: 13]])
        ///     .formatted(.prerequisite(minimum: .abbreviated))
        /// // "Strength 13+"
        ///
        /// Prerequisite(abilities: [[.strength: 13]])
        ///     .formatted(.prerequisite(minimum: .spelledOut))
        /// // "Strength 13 or higher"
        /// ```
        public enum Minimum: String, CaseIterable, Codable, Sendable {
            /// Use a plus sign after the score, as in 2024 books.
            case abbreviated

            /// Use words after the score, as in 2014 books.
            case spelledOut
        }

        /// How to write the use of armor.
        ///
        /// For example:
        /// ```swift
        /// Prerequisite(proficiencies: [.armor(.medium)])
        ///     .formatted(.prerequisite(training: .training))
        /// // "Medium Armor Training"
        ///
        /// Prerequisite(proficiencies: [.armor(.medium)])
        ///     .formatted(.prerequisite(training: .proficiency))
        /// // "Proficiency with medium armor"
        /// ```
        public enum Training: String, CaseIterable, Codable, Sendable {
            /// Call it training, as in 2024 books.
            case training

            /// Call it proficiency, as in 2014 books.
            case proficiency
        }

        /// How to capitalize the names of content.
        public var `case`: Case

        /// Whether to say what kind of thing a species or feature is.
        public var kind: Kind

        /// How to write the number of a level.
        public var level: Level

        /// How to write that an ability score may be higher.
        public var minimum: Minimum

        /// How to write the use of armor.
        public var training: Training

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the names of content.
        ///   - kind: Whether to say what kind of thing a species or feature is.
        ///   - level: How to write the number of a level.
        ///   - minimum: How to write that an ability score may be higher.
        ///   - training: How to write the use of armor.
        ///   - locale: The locale of the format style.
        public init(
            case: Case = .titleCased,
            kind: Kind = .shown,
            level: Level = .cardinal,
            minimum: Minimum = .abbreviated,
            training: Training = .training,
            locale: Locale = .autoupdatingCurrent,
        ) {
            self.case = `case`
            self.kind = kind
            self.level = level
            self.minimum = minimum
            self.training = training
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

public extension Prerequisite.FormatStyle {
    /// Converts between ``Prerequisite`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Prerequisite.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Prerequisite) -> AttributedString {
            var attributed = style.join(style.parts(of: value))
            if let note = value.note {
                attributed = AttributedString(
                    localized: "\(attributed). \(note.formatted(.markup.attributed.locale(style.locale)))",
                    bundle: .module,
                    locale: style.locale,
                )
            }

            attributed.prerequisite = value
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
    func format(_ value: Prerequisite) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Prerequisite.FormatStyle {
    /// Returns a format style to format a prerequisite.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the names of content.
    ///   - kind: Whether to say what kind of thing a species or feature is.
    ///   - level: How to write the number of a level.
    ///   - minimum: How to write that an ability score may be higher.
    ///   - training: How to write the use of armor.
    /// - Returns: Format style.
    static func prerequisite(
        case: Self.Case = .titleCased,
        kind: Self.Kind = .shown,
        level: Self.Level = .cardinal,
        minimum: Self.Minimum = .abbreviated,
        training: Self.Training = .training,
    ) -> Self {
        Self(case: `case`, kind: kind, level: level, minimum: minimum, training: training)
    }
}

public extension Prerequisite {
    /// Converts between collections of ``Prerequisite`` values and their textual representations.
    ///
    /// A character needs to meet only one of the prerequisites, so what they all have in common is printed once, and
    /// followed by a choice of what each adds to it.
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle, Sendable where Base.Element == Prerequisite {
        /// Format style to use for values.
        public private(set) var memberStyle: Prerequisite.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: Prerequisite.FormatStyle, locale: Locale = .autoupdatingCurrent) {
            self.memberStyle = memberStyle
            self.locale = locale
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var new = self
            new.locale = locale
            return new
        }
    }
}

public extension Prerequisite.ListFormatStyle {
    /// Converts between collections of ``Prerequisite`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Prerequisite.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            guard let first = value.first else { return AttributedString() }
            let memberStyle = style.memberStyle.locale(style.locale)

            // Prerequisites that differ only in their ability scores are one with a choice of scores, which prints
            // the score once.
            var merged = first
            merged.abilities = value.flatMap(\.abilities)
            let isMergeable = value.allSatisfy { prerequisite in
                var other = prerequisite
                other.abilities = merged.abilities
                return !prerequisite.abilities.isEmpty && other == merged
            }
            if value.count == 1 || isMergeable {
                return memberStyle.attributed.format(merged)
            }

            // A note belongs to one of the choices, and ends a sentence, so the choices can't be a list.
            if value.contains(where: { $0.note != nil }) {
                return value.dropFirst().reduce(memberStyle.attributed.format(first)) { attributed, prerequisite in
                    AttributedString(
                        localized: "\(attributed) Or, \(memberStyle.attributed.format(prerequisite))",
                        bundle: .module,
                        locale: style.locale,
                    )
                }
            }

            let parts = value.map(memberStyle.parts(of:))
            let shared = parts[0].filter { part in parts.allSatisfy { $0.contains(part) } }
            let choices = parts
                .map { memberStyle.join($0.filter { !shared.contains($0) }) }
                .filter { !$0.characters.isEmpty }
            guard !choices.isEmpty else { return memberStyle.join(shared) }

            return memberStyle.join(shared + [choices.formatted(.list(type: .or).locale(style.locale))])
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
    func format(_ value: Base) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle {
    /// Returns a format style to format collections of prerequisites.
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func prerequisites<Base>(memberStyle: Prerequisite.FormatStyle) -> Self
        where Self == Prerequisite.ListFormatStyle<Base>
    {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format collections of prerequisites.
    /// - Returns: Format style.
    static func prerequisites<Base>() -> Self where Self == Prerequisite.ListFormatStyle<Base> {
        Self(memberStyle: Prerequisite.FormatStyle())
    }
}
