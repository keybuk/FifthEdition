//
//  CharacterClass+StartingProficiencies+ArmorTraining+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

public extension CharacterClass.StartingProficiencies.ArmorTraining {
    /// Converts between collections of ``CharacterClass/StartingProficiencies/ArmorTraining`` values and their textual
    /// representations.
    ///
    /// The categories of armor are listed first, in the order given, and then shields and any armor that is described.
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle, Sendable
        where Base.Element == CharacterClass.StartingProficiencies.ArmorTraining
    {
        /// How to capitalize the names of categories.
        ///
        /// For example:
        /// ```swift
        /// let armor: [CharacterClass.StartingProficiencies.ArmorTraining] = [
        ///     .category(.light),
        ///     .category(.medium),
        /// ]
        ///
        /// armor
        ///     .formatted(.armorTraining(case: .capitalized))
        /// // "Light and Medium armor"
        ///
        /// armor
        ///     .formatted(.armorTraining(case: .sentence))
        /// // "Light and medium armor"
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
        /// let armor: [CharacterClass.StartingProficiencies.ArmorTraining] = [
        ///     .category(.light),
        ///     .category(.medium),
        /// ]
        ///
        /// armor
        ///     .formatted(.armorTraining(noun: .shared))
        /// // "Light and Medium armor"
        ///
        /// armor
        ///     .formatted(.armorTraining(noun: .repeated))
        /// // "Light armor, Medium armor"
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

public extension CharacterClass.StartingProficiencies.ArmorTraining.ListFormatStyle {
    /// Converts between collections of ``CharacterClass/StartingProficiencies/ArmorTraining`` values and their
    /// attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: CharacterClass.StartingProficiencies.ArmorTraining.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            // Categories come first, and share the noun when there is one for all of them.
            let categories = value.compactMap(style.name(of:))
            let named: [AttributedString] = switch style.noun {
            case .shared where categories.isEmpty: []
            case .shared:
                [style.armor(categories.formatted(.list(type: .and).locale(style.locale)))]
            case .repeated: categories.map(style.armor(_:))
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

private extension CharacterClass.StartingProficiencies.ArmorTraining.ListFormatStyle {
    /// Formats categories of armor followed by the noun.
    /// - Parameter categories: Names of the categories.
    /// - Returns: Categories as armor, such as "Light armor".
    func armor(_ categories: AttributedString) -> AttributedString {
        AttributedString(localized: "\(categories) armor", bundle: .module, locale: locale)
    }

    /// Formats armor that doesn't take the noun: shields, and armor that is described.
    /// - Parameter training: Armor to format.
    /// - Returns: Formatted armor, or `nil` when it does take the noun.
    func format(other training: Base.Element) -> AttributedString? {
        switch training {
        case .category(.shield):
            switch `case` {
            case .capitalized: AttributedString(localized: "Shields", bundle: .module, locale: locale)
            case .sentence: AttributedString(localized: "shields", bundle: .module, locale: locale)
            }
        case .category: nil
        case let .described(text, _): text.formatted(.markup.attributed.locale(locale))
        }
    }

    /// Returns the name of a category, or `nil` for anything that isn't one that takes the noun.
    /// - Parameter training: Armor to name.
    /// - Returns: Name of the category on its own, such as "Light".
    func name(of training: Base.Element) -> AttributedString? {
        guard case let .category(category) = training, category != .shield else { return nil }
        // Capitalization of English game term not localized.
        return switch `case` {
        case .capitalized: AttributedString(category.rawValue.capitalized)
        case .sentence: AttributedString(category.rawValue.lowercased())
        }
    }
}

public extension FormatStyle {
    /// Returns a format style to format collections of armor that a class gives training with.
    ///
    /// - Parameters:
    ///   - case: How to capitalize the names of categories.
    ///   - noun: How to say what the categories are of.
    /// - Returns: Format style.
    static func armorTraining<Base>(case: Self.Case = .capitalized, noun: Self.Noun = .shared) -> Self
        where Self == CharacterClass.StartingProficiencies.ArmorTraining.ListFormatStyle<Base>
    {
        Self(case: `case`, noun: noun)
    }
}
