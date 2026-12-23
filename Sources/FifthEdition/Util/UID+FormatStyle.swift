//
//  UID+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import Foundation

public extension UID {
    /// Converts between ``UID`` values and their textual representations.
    ///
    /// The identifier is formatted as the name of the content, and its attributed text refers to the content in the
    /// same way as a tag in inline markup, see <doc:Markup>. An identifier doesn't say what kind of content it is for,
    /// so the format style does.
    ///
    /// For example:
    /// ```swift
    /// UID("Shove Aside", source: "DMG")
    ///     .formatted(.uid(.action))
    /// // "Shove Aside"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// Kind of content that is identified.
        public var entity: Entity

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - entity: Kind of content that is identified.
        ///   - locale: The locale of the format style.
        public init(entity: Entity, locale: Locale = .autoupdatingCurrent) {
            self.entity = entity
            self.locale = locale
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var new = self
            new.locale = locale
            return new
        }
    }

    /// Returns a value formatted using the specified style.
    func formatted<S: Foundation.FormatStyle>(_ style: S) -> S.FormatOutput where S.FormatInput == Self {
        style.format(self)
    }
}

public extension UID.FormatStyle {
    /// Converts between ``UID`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: UID.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: UID) -> AttributedString {
            var attributed = AttributedString(value.name)
            attributed.reference = .content(style.entity, name: value.name, source: value.source)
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
    func format(_ value: UID) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == UID.FormatStyle {
    /// Returns a format style to format an identifier.
    ///
    /// - Parameters:
    ///   - entity: Kind of content that is identified.
    /// - Returns: Format style.
    static func uid(_ entity: Entity) -> Self {
        Self(entity: entity)
    }
}

public extension UID {
    /// Converts between collections of ``UID`` values and their textual representations.
    ///
    /// The identifiers are listed in the order that they are in the collection, since identifiers have no order of
    /// their own.
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle, Sendable where Base.Element == UID {
        /// Format style to use for values.
        public private(set) var memberStyle: UID.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: UID.FormatStyle, locale: Locale = .autoupdatingCurrent) {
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

public extension UID.ListFormatStyle {
    /// Converts between collections of ``UID`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: UID.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            value
                .map { uid in
                    uid.formatted(style.memberStyle.locale(style.locale).attributed)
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
    /// Returns a format style to format collections of identifiers.
    ///
    /// - Parameters:
    ///   - entity: Kind of content that is identified.
    /// - Returns: Format style.
    static func uids<Base>(_ entity: Entity) -> Self where Self == UID.ListFormatStyle<Base> {
        Self(memberStyle: UID.FormatStyle(entity: entity))
    }
}
