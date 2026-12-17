//
//  Spell+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation

public extension Spell {
    /// Converts between ``Spell`` values and the textual representations of their level and school of magic.
    ///
    /// The first word of the formatted value is always capitalized, since it begins the line beneath the name of
    /// the spell.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// let fireball = Spell(
        ///     name: "Fireball",
        ///     source: "XPHB",
        ///     level: 3,
        ///     school: .evocation,
        ///     castingTime: [ActivationTime(.action, number: 1)],
        ///     range: EffectRange(.point, distance: .feet(150)),
        ///     duration: [EffectDuration(.instant)],
        ///     entries: [],
        /// )
        ///
        /// fireball
        ///     .formatted(.spell(case: .capitalized))
        /// // "Level 3 Evocation"
        ///
        /// fireball
        ///     .formatted(.spell(case: .lowercased))
        /// // "Level 3 evocation"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word, as in 2024 stat blocks.
            case capitalized

            /// Use lowercase, as in 2014 stat blocks.
            case lowercased
        }

        /// How to write the number of the level of a spell.
        ///
        /// For example:
        /// ```swift
        /// let fireball = Spell(
        ///     name: "Fireball",
        ///     source: "XPHB",
        ///     level: 3,
        ///     school: .evocation,
        ///     castingTime: [ActivationTime(.action, number: 1)],
        ///     range: EffectRange(.point, distance: .feet(150)),
        ///     duration: [EffectDuration(.instant)],
        ///     entries: [],
        /// )
        ///
        /// fireball
        ///     .formatted(.spell(number: .cardinal))
        /// // "Level 3 Evocation"
        ///
        /// fireball
        ///     .formatted(.spell(number: .ordinal))
        /// // "3rd-Level Evocation"
        /// ```
        public enum Number: String, CaseIterable, Codable, Sendable {
            /// Use a cardinal number after the word, as in 2024 stat blocks.
            case cardinal

            /// Use an ordinal number before the word, as in 2014 stat blocks.
            case ordinal
        }

        /// Whether a spell that can be cast as a ritual is tagged as one.
        ///
        /// For example:
        /// ```swift
        /// let alarm = Spell(
        ///     name: "Alarm",
        ///     source: "XPHB",
        ///     level: 1,
        ///     school: .abjuration,
        ///     canBeRitual: true,
        ///     castingTime: [ActivationTime(.minute, number: 1)],
        ///     range: EffectRange(.point, distance: .feet(30)),
        ///     duration: [EffectDuration(.timed(8...8, .hour))],
        ///     entries: [],
        /// )
        ///
        /// alarm
        ///     .formatted(.spell(ritual: .hidden))
        /// // "Level 1 Abjuration"
        ///
        /// alarm
        ///     .formatted(.spell(ritual: .shown))
        /// // "Level 1 Abjuration (Ritual)"
        /// ```
        public enum Ritual: String, CaseIterable, Codable, Sendable {
            /// Leave the tag out, as in 2024 stat blocks, which give it in the casting time.
            case hidden

            /// Tag the spell as a ritual, as in 2014 stat blocks.
            case shown
        }

        /// How to capitalize the formatted value.
        public var `case`: Case

        /// How to write the number of the level of the spell.
        public var number: Number

        /// Whether a spell that can be cast as a ritual is tagged as one.
        public var ritual: Ritual

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the formatted value.
        ///   - number: How to write the number of the level of the spell.
        ///   - ritual: Whether a spell that can be cast as a ritual is tagged as one.
        ///   - locale: The locale of the format style.
        public init(case: Case = .capitalized,
                    number: Number = .cardinal,
                    ritual: Ritual = .hidden,
                    locale: Locale = .autoupdatingCurrent)
        {
            self.case = `case`
            self.number = number
            self.ritual = ritual
            self.locale = locale
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var new = self
            new.locale = locale
            return new
        }

        /// Returns the matching style for formatting ``SpellSchool``.
        fileprivate var spellSchool: SpellSchool.FormatStyle {
            switch `case` {
            case .capitalized: .spellSchool(case: .capitalized)
            case .lowercased: .spellSchool(case: .lowercased)
            }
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

public extension Spell.FormatStyle {
    /// Converts between ``Spell`` values and the attributed textual representations of their level and school of
    /// magic.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Spell.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Spell) -> AttributedString {
            var attributed: AttributedString
            if value.level == 0 {
                // The school begins the line, so is always capitalized
                let schoolStyle = SpellSchool.FormatStyle(case: .capitalized).attributed.locale(style.locale)
                attributed = switch style.case {
                case .capitalized:
                    AttributedString(
                        localized: "\(value.school, format: schoolStyle) Cantrip",
                        bundle: .module,
                        locale: style.locale,
                    )
                case .lowercased:
                    AttributedString(
                        localized: "\(value.school, format: schoolStyle) cantrip",
                        bundle: .module,
                        locale: style.locale,
                    )
                }
            } else {
                let schoolStyle = style.spellSchool.attributed.locale(style.locale)
                switch style.number {
                case .cardinal:
                    let number = value.level.formatted(.number.locale(style.locale))
                    attributed = AttributedString(
                        localized: "Level \(number) \(value.school, format: schoolStyle)",
                        bundle: .module,
                        locale: style.locale,
                    )
                case .ordinal:
                    let formatter = NumberFormatter()
                    formatter.numberStyle = .ordinal
                    formatter.locale = style.locale

                    let ordinal = formatter.string(from: value.level as NSNumber)
                        ?? value.level.formatted(.number.locale(style.locale))
                    attributed = switch style.case {
                    case .capitalized:
                        AttributedString(
                            localized: "\(ordinal)-Level \(value.school, format: schoolStyle)",
                            bundle: .module,
                            locale: style.locale,
                        )
                    case .lowercased:
                        AttributedString(
                            localized: "\(ordinal)-level \(value.school, format: schoolStyle)",
                            bundle: .module,
                            locale: style.locale,
                        )
                    }
                }
            }

            attributed.spellLevel = value.level

            // Subschools of the spell, then "ritual" and "technomagic" where they apply
            var tags = value.subschools
                .map(\.rawValue)
                .sorted()
                .map { subschool in
                    // Capitalization of English game term not localized
                    switch style.case {
                    case .capitalized: AttributedString(subschool.capitalized)
                    case .lowercased: AttributedString(subschool.lowercased())
                    }
                }

            if value.canBeRitual, style.ritual == .shown {
                let ritual = switch style.case {
                case .capitalized: AttributedString(localized: "Ritual", bundle: .module, locale: style.locale)
                case .lowercased: AttributedString(localized: "ritual", bundle: .module, locale: style.locale)
                }
                tags.append(ritual)
            }

            if value.isTechnomagic {
                let technomagic = switch style.case {
                case .capitalized: AttributedString(localized: "Technomagic", bundle: .module, locale: style.locale)
                case .lowercased: AttributedString(localized: "technomagic", bundle: .module, locale: style.locale)
                }
                tags.append(technomagic)
            }

            if !tags.isEmpty {
                let list = tags.formatted(.list(type: .and, width: .narrow).locale(style.locale))
                attributed = AttributedString(
                    localized: "\(attributed) (\(list))",
                    bundle: .module,
                    locale: style.locale,
                )
            }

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
    func format(_ value: Spell) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Spell.FormatStyle {
    /// Returns a format style to format the level and school of magic of a spell.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    ///   - number: How to write the number of the level of the spell.
    ///   - ritual: Whether a spell that can be cast as a ritual is tagged as one.
    /// - Returns: Format style.
    static func spell(case: Self.Case = .capitalized,
                      number: Self.Number = .cardinal,
                      ritual: Self.Ritual = .hidden) -> Self
    {
        Self(case: `case`, number: number, ritual: ritual)
    }
}
