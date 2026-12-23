//
//  Rule+RuleType+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import Foundation

public extension Rule.RuleType {
    /// Converts between ``Rule/RuleType`` values and their textual representations.
    ///
    /// For example:
    /// ```swift
    /// Rule.RuleType.optional
    ///     .formatted(.ruleType)
    /// // "Optional Rule"
    /// ```
    struct FormatStyle: Foundation.FormatStyle, Sendable {
        /// The locale of the format style.
        public var locale: Locale

        /// Creates a format style.
        ///
        /// - Parameters:
        ///   - locale: The locale of the format style.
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

public extension Rule.RuleType.FormatStyle {
    /// Converts between ``Rule/RuleType`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Rule.RuleType.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Rule.RuleType) -> AttributedString {
            var attributed = switch value {
            case .core: AttributedString(localized: "Core Rule", bundle: .module, locale: style.locale)
            case .optional: AttributedString(localized: "Optional Rule", bundle: .module, locale: style.locale)
            case .variant: AttributedString(localized: "Variant Rule", bundle: .module, locale: style.locale)
            case .variantOptional: AttributedString(
                    localized: "Variant Optional Rule",
                    bundle: .module,
                    locale: style.locale,
                )
            case .variantVariant: AttributedString(
                    localized: "Variant Variant Rule",
                    bundle: .module,
                    locale: style.locale,
                )
            }

            attributed.ruleType = value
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
    func format(_ value: Rule.RuleType) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Rule.RuleType.FormatStyle {
    /// Returns a format style to format a type of rule.
    static var ruleType: Self { Self() }
}
