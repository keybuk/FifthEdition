//
//  Domain+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation

public extension Domain {
    /// Converts between ``Domain`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Domain.tempest
    ///     .formatted(.domain)
    /// // "Tempest"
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

public extension Domain.FormatStyle {
    /// Converts between ``Domain`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Domain.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Domain) -> AttributedString {
            // The names are always capitalized.
            var attributed = AttributedString(value.rawValue)
            attributed.domain = value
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
    func format(_ value: Domain) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Domain.FormatStyle {
    /// Returns a format style to format a domain of a deity.
    static var domain: Self {
        Self()
    }
}

public extension Domain {
    /// Converts between collections of ``Domain`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// let domains: Set<Domain> = [.war, .life]
    /// domains.formatted(.domains())
    /// // "Life, War"
    /// ```
    struct ListFormatStyle<Base: Collection>: Foundation.FormatStyle, Sendable where Base.Element == Domain {
        /// Format style to use for values.
        public private(set) var memberStyle: Domain.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - memberStyle: Format style to use for values.
        ///   - locale: The locale of the format style.
        public init(memberStyle: Domain.FormatStyle, locale: Locale = .autoupdatingCurrent) {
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

public extension Domain.ListFormatStyle {
    /// Converts between collections of ``Domain`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Domain.ListFormatStyle<Base>

        /// Formats a value, using this style.
        public func format(_ value: Base) -> AttributedString {
            value
                .sorted()
                .formatted(.list(memberStyle: style.memberStyle.attributed, type: .and, width: .narrow)
                    .locale(style.locale))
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
    /// Returns a format style to format the domains of a deity.
    /// - Parameters:
    ///   - memberStyle: Format style to use for values.
    /// - Returns: Format style.
    static func domains<Base>(memberStyle: Domain.FormatStyle) -> Self where Self == Domain.ListFormatStyle<Base> {
        Self(memberStyle: memberStyle)
    }

    /// Returns a format style to format the domains of a deity.
    /// - Returns: Format style.
    static func domains<Base>() -> Self where Self == Domain.ListFormatStyle<Base> {
        Self(memberStyle: Domain.FormatStyle())
    }
}
