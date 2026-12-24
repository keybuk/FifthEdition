//
//  CreatureTypes+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

import Foundation

public extension CreatureTypes {
    /// Converts between ``CreatureTypes`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to capitalize the formatted value.
        ///
        /// For example:
        /// ```swift
        /// CreatureTypes(.dragon, tags: ["chromatic"])
        ///     .formatted(.creatureTypes(case: .capitalized))
        /// // "Dragon (Chromatic)"
        ///
        /// CreatureTypes(.dragon, tags: ["chromatic"])
        ///     .formatted(.creatureTypes(case: .lowercased))
        /// // "dragon (chromatic)"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each word, as in 2024 stat blocks.
            case capitalized

            /// Use lowercase, as in 2014 stat blocks.
            case lowercased
        }

        /// How to capitalize the formatted value.
        public var `case`: Case

        /// How to format the swarm size.
        public var size: Size.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the formatted value.
        ///   - size: How to format the swarm size.
        ///   - locale: The locale of the format style.
        public init(case: Case = .capitalized,
                    size: Size.FormatStyle,
                    locale: Locale = .autoupdatingCurrent)
        {
            self.case = `case`
            self.size = size
            self.locale = locale
        }

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the formatted value.
        ///   - size: How to capitalize the formatted swarm size.
        ///   - locale: The locale of the format style.
        public init(case: Case = .capitalized,
                    size: Size.FormatStyle.Case = .capitalized,
                    locale: Locale = .autoupdatingCurrent)
        {
            self.case = `case`
            self.size = Size.FormatStyle(case: size)
            self.locale = locale
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var new = self
            new.locale = locale
            return new
        }

        /// Returns the matching style for formatting ``CreatureType``.
        fileprivate var creatureType: CreatureType.FormatStyle {
            switch `case` {
            case .capitalized: .creatureType(case: .capitalized)
            case .lowercased: .creatureType(case: .lowercased)
            }
        }

        /// Returns the matching style for formatting ``Tag``.
        fileprivate var tag: Tag.FormatStyle {
            switch `case` {
            case .capitalized: .tag(case: .capitalized)
            case .lowercased: .tag(case: .lowercased)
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

public extension CreatureTypes.FormatStyle {
    /// Converts between ``CreatureTypes`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: CreatureTypes.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: CreatureTypes) -> AttributedString {
            var attributed = AttributedString()

            if value.isHidden {
                if let typeNote = value.typeNote {
                    attributed += MarkupFormatStyle(locale: style.locale).attributed.format(typeNote)
                }

                attributed.creatureTypes = value
                return attributed
            }

            if let swarmSize = value.swarmSize {
                attributed +=
                    AttributedString(
                        localized: "swarm of \(swarmSize, format: style.size.attributed) ",
                        bundle: .module,
                        locale: style.locale,
                    )
            }

            var typeStyle = style.creatureType
            typeStyle.form = value.swarmSize != nil ? .plural : .normal

            attributed += value.types
                .sorted { $0.rawValue < $1.rawValue }
                .map { type in
                    type.formatted(typeStyle.attributed.locale(style.locale))
                }
                .formatted(.list(type: .or).locale(style.locale))

            if !value.tags.isEmpty {
                attributed += " "
                attributed += value.tags
                    .formatted(.group(style: .tags(memberStyle: style.tag).attributed).locale(style.locale))
            }

            if let note = value.note {
                attributed += " "
                attributed += AttributedString(note)
            }

            if let typeNote = value.typeNote {
                attributed += " "
                attributed += MarkupFormatStyle(locale: style.locale).attributed.format(typeNote)
            }

            attributed.creatureTypes = value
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
    func format(_ value: CreatureTypes) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == CreatureTypes.FormatStyle {
    /// Returns a format style to format creature types.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the formatted value.
    ///   - size: How to capitalize the formatted swarm size.
    /// - Returns: Formatted value.
    static func creatureTypes(case: Self.Case = .capitalized, size: Size.FormatStyle.Case = .capitalized) -> Self {
        Self(case: `case`, size: size)
    }
}
