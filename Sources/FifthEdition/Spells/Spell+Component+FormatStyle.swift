//
//  Spell+Component+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation

public extension Spell.Component {
    /// Converts between ``Spell/Component`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Spell.Component.verbal
    ///     .formatted(.spellComponent)
    /// // "V"
    ///
    /// Spell.Component.material("a tiny ball of bat guano and sulfur")
    ///     .formatted(.spellComponent)
    /// // "M (a tiny ball of bat guano and sulfur)"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameter locale: The locale of the format style.
        public init(locale: Locale = .autoupdatingCurrent) {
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

public extension Spell.Component.FormatStyle {
    /// Converts between ``Spell/Component`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Spell.Component.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Spell.Component) -> AttributedString {
            var attributed: AttributedString
            switch value {
            case .verbal:
                attributed = AttributedString(localized: "V", bundle: .module, locale: style.locale)
            case .somatic:
                attributed = AttributedString(localized: "S", bundle: .module, locale: style.locale)
            case let .material(material):
                if material.text.isEmpty {
                    attributed = AttributedString(localized: "M", bundle: .module, locale: style.locale)
                } else {
                    let text = MarkupFormatStyle(locale: style.locale).attributed.format(material.text)
                    attributed = AttributedString(localized: "M (\(text))", bundle: .module, locale: style.locale)
                }
            case .royalty:
                attributed = AttributedString(localized: "R", bundle: .module, locale: style.locale)
            }

            attributed.spellComponent = value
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
    func format(_ value: Spell.Component) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Spell.Component.FormatStyle {
    /// Format style to format a component of a spell.
    static var spellComponent: Self {
        Self()
    }
}

public extension Spell.Component {
    /// Converts between collections of ``Spell/Component`` values and their textual representations.
    ///
    /// The components are listed in the order a spell gives them.
    ///
    /// For example:
    /// ```swift
    /// let components: Set<Spell.Component> = [.material("a pinch of salt"), .somatic, .verbal]
    ///
    /// components
    ///     .formatted(.spellComponents())
    /// // "V, S, M (a pinch of salt)"
    /// ```
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle, Sendable
        where Base.Element == Spell.Component
    {
        /// Format style to use for values.
        public private(set) var memberStyle: Spell.Component.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: Spell.Component.FormatStyle = Spell.Component.FormatStyle(),
                    locale: Locale = .autoupdatingCurrent)
        {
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

public extension Spell.Component.ListFormatStyle {
    /// Converts between collections of ``Spell/Component`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Spell.Component.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            value
                .sorted()
                .map { component in
                    component.formatted(style.memberStyle.locale(style.locale).attributed)
                }
                .formatted(.list(type: .and, width: .narrow).locale(style.locale))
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
    /// Returns a format style to format collections of spell components.
    ///
    /// - Returns: Format style.
    static func spellComponents<Base>() -> Self where Self == Spell.Component.ListFormatStyle<Base> {
        Self()
    }
}
