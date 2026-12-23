//
//  Entry+Table+Cell+Roll+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import Foundation

public extension Entry.Table.Cell.Roll {
    /// Converts between ``Entry/Table/Cell/Roll`` values and their textual representations.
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

public extension Entry.Table.Cell.Roll.FormatStyle {
    /// Converts between ``Entry/Table/Cell/Roll`` values and their attributed textual representations.
    struct Attributed: Foundation.FormatStyle, Sendable {
        /// Format style to use.
        public private(set) var style: Entry.Table.Cell.Roll.FormatStyle

        /// Formats a value, using this style.
        public func format(_ value: Entry.Table.Cell.Roll) -> AttributedString {
            var attributed = switch value {
            case let .exact(number, pad):
                numberStyle(pad: pad).format(number)

            case let .range(min, max, pad):
                AttributedString(
                    localized: "\(min, format: numberStyle(pad: pad))–\(max, format: numberStyle(pad: pad))",
                    bundle: .module,
                    locale: style.locale,
                )
            }
            attributed.tableRoll = value
            return attributed
        }

        /// Modifies the format style to use the specified locale.
        public func locale(_ locale: Locale) -> Self {
            var new = self
            new.style = style.locale(locale)
            return new
        }

        /// Returns the format style for the numbers of a roll.
        /// - Parameter pad: Whether numbers have at least two digits.
        /// - Returns: Format style.
        private func numberStyle(pad: Bool?) -> IntegerFormatStyle<Int>.Attributed {
            IntegerFormatStyle<Int>(locale: style.locale)
                .precision(.integerLength((pad == true ? 2 : 1)...))
                .grouping(.never)
                .attributed
        }
    }

    /// Returns an equivalent attributed format style.
    var attributed: Attributed {
        Attributed(style: self)
    }

    /// Formats a value, using this style.
    func format(_ value: Entry.Table.Cell.Roll) -> String {
        String(attributed.format(value).characters)
    }
}

public extension FormatStyle where Self == Entry.Table.Cell.Roll.FormatStyle {
    /// Returns a format style to format the roll matched by a cell of a table.
    static var tableRoll: Self {
        Self()
    }
}
