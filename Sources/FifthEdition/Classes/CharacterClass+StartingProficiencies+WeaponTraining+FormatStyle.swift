//
//  CharacterClass+StartingProficiencies+WeaponTraining+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

public extension CharacterClass.StartingProficiencies.WeaponTraining {
    /// Converts between collections of ``CharacterClass/StartingProficiencies/WeaponTraining`` values and their textual
    /// representations.
    ///
    /// The categories of weapon are listed first, in the order given, and then any weapons that are described.
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle, Sendable
        where Base.Element == CharacterClass.StartingProficiencies.WeaponTraining
    {
        /// How to capitalize the names of categories.
        ///
        /// For example:
        /// ```swift
        /// let weapons: [CharacterClass.StartingProficiencies.WeaponTraining] = [
        ///     .category(.simple),
        ///     .category(.martial),
        /// ]
        ///
        /// weapons
        ///     .formatted(.weaponTraining(case: .capitalized))
        /// // "Simple and Martial weapons"
        ///
        /// weapons
        ///     .formatted(.weaponTraining(case: .sentence))
        /// // "Simple and martial weapons"
        /// ```
        public enum Case: String, CaseIterable, Codable, Sendable {
            /// Capitalize each category, as for classes in 2024 books.
            case capitalized

            /// Capitalize only the first word of the list, as for classes in 2014 books.
            case sentence
        }

        /// How to say what the categories are of.
        ///
        /// For example:
        /// ```swift
        /// let weapons: [CharacterClass.StartingProficiencies.WeaponTraining] = [
        ///     .category(.simple),
        ///     .category(.martial),
        /// ]
        ///
        /// weapons
        ///     .formatted(.weaponTraining(noun: .shared))
        /// // "Simple and Martial weapons"
        ///
        /// weapons
        ///     .formatted(.weaponTraining(noun: .repeated))
        /// // "Simple weapons, Martial weapons"
        /// ```
        public enum Noun: String, CaseIterable, Codable, Sendable {
            /// Say it once after all of the categories, as for classes in 2024 books.
            case shared

            /// Say it for each category, as for classes in 2014 books.
            case repeated
        }

        /// How to capitalize the names of categories.
        public var `case`: Case

        /// How to say what the categories are of.
        public var noun: Noun

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - case: How to capitalize the names of categories.
        ///   - noun: How to say what the categories are of.
        ///   - locale: The locale of the format style.
        public init(case: Case = .capitalized, noun: Noun = .shared, locale: Locale = .autoupdatingCurrent) {
            self.case = `case`
            self.noun = noun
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

public extension CharacterClass.StartingProficiencies.WeaponTraining.ListFormatStyle {
    /// Converts between collections of ``CharacterClass/StartingProficiencies/WeaponTraining`` values and their
    /// attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: CharacterClass.StartingProficiencies.WeaponTraining.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            // Categories come first, and share the noun when there is one for all of them.
            let categories = value.compactMap(style.name(of:))
            let named: [AttributedString] = switch style.noun {
            case .shared where categories.isEmpty: []
            case .shared:
                [style.weapons(categories.formatted(.list(type: .and).locale(style.locale)))]
            case .repeated: categories.map(style.weapons(_:))
            }
            let others = value.compactMap(style.format(other:))

            let width: AttributedListFormatStyle<AttributedStringStyle, [AttributedString]>.Width = switch style.noun {
            case .shared: .standard
            case .repeated: .narrow
            }
            let list = (named + others).formatted(.list(type: .and, width: width).locale(style.locale))
            return switch style.case {
            case .capitalized: list
            case .sentence: list.sentenceCased
            }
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

private extension CharacterClass.StartingProficiencies.WeaponTraining.ListFormatStyle {
    /// Formats weapons that aren't a category.
    /// - Parameter training: Weapons to format.
    /// - Returns: Formatted weapons, or `nil` when they are a category.
    func format(other training: Base.Element) -> AttributedString? {
        switch training {
        case .category: nil
        case let .described(text): text.formatted(.markup.attributed.locale(locale))
        case let .optional(text):
            AttributedString(
                localized: "\(text.formatted(.markup.attributed.locale(locale))) (optional)",
                bundle: .module,
                locale: locale,
            )
        }
    }

    /// Returns the name of a category, or `nil` for anything that isn't one that takes the noun.
    /// - Parameter training: Weapons to name.
    /// - Returns: Name of the category on its own, such as "Simple".
    func name(of training: Base.Element) -> AttributedString? {
        guard case let .category(category) = training else { return nil }
        // Capitalization of English game term not localized.
        return switch `case` {
        case .capitalized: AttributedString(category.rawValue.capitalized)
        case .sentence: AttributedString(category.rawValue.lowercased())
        }
    }

    /// Formats categories of weapons followed by the noun.
    /// - Parameter categories: Names of the categories.
    /// - Returns: Categories as weapons, such as "Simple weapons".
    func weapons(_ categories: AttributedString) -> AttributedString {
        AttributedString(localized: "\(categories) weapons", bundle: .module, locale: locale)
    }
}

public extension FormatStyle {
    /// Returns a format style to format collections of weapons that a class gives proficiency with.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the names of categories.
    ///   - noun: How to say what the categories are of.
    /// - Returns: Format style.
    static func weaponTraining<Base>(case: Self.Case = .capitalized, noun: Self.Noun = .shared) -> Self
        where Self == CharacterClass.StartingProficiencies.WeaponTraining.ListFormatStyle<Base>
    {
        Self(case: `case`, noun: noun)
    }
}
