//
//  Creature+Resources+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 8/22/26.
//

import Foundation

public extension Creature.Resources {
    /// Converts between ``Creature/Resources`` values and their textual representations.
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// How to format the resource.
        public var resource: Resource.FormatStyle

        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - style: How to format the resource.
        ///   - locale: The locale of the format style.
        public init(style: Resource.FormatStyle, locale: Locale = .autoupdatingCurrent) {
            resource = style
            self.locale = locale
        }

        /// Creates a format style.
        ///
        /// - Parameter locale: The locale of the format style.
        public init(locale: Locale = .autoupdatingCurrent) {
            resource = Resource.FormatStyle()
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

public extension Creature.Resources.FormatStyle {
    /// Converts between ``Resources`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Creature.Resources.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Creature.Resources) -> AttributedString {
            var attributed = value.resources
                .sorted { $0.key < $1.key }
                .map { name, resource in
                    AttributedString(
                        localized: "\(name) \(resource, format: .resource.attributed)",
                        bundle: .module,
                        locale: style.locale,
                    )
                }
                .formatted(.list(type: .and, width: .narrow).locale(style.locale))

            attributed.creature.resources = value
            return attributed
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            Attributed(style: style.locale(locale))
        }
    }

    /// Returns an equivalent attributed format style.
    var attributed: Attributed {
        Attributed(style: self)
    }

    /// Formats a value, using this style.
    func format(_ value: Creature.Resources) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Creature.Resources.FormatStyle {
    /// Returns a format style to format resources.
    static var resources: Self {
        Self(style: Resource.FormatStyle())
    }
}
