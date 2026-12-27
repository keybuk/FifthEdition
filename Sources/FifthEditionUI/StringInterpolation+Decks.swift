//
//  StringInterpolation+Decks.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: Card.Suit

    /// Appends a formatted `Card.Suit`.
    ///
    /// - Parameters:
    ///   - cardSuit: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ cardSuit: Card.Suit,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(cardSuit, format: .cardSuit, style: style, locale: locale)
    }

    /// Appends a `Card.Suit`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - cardSuit: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ cardSuit: Card.Suit,
        format: Card.Suit.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(cardSuit)))
    }

    // MARK: Card.Value

    /// Appends a formatted `Card.Value`.
    ///
    /// - Parameters:
    ///   - cardValue: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ cardValue: Card.Value,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(cardValue, format: .cardValue, style: style, locale: locale)
    }

    /// Appends a `Card.Value`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - cardValue: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ cardValue: Card.Value,
        format: Card.Value.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(cardValue)))
    }

    // MARK: Deck.CardReference

    /// Appends a formatted `Deck.CardReference`.
    ///
    /// - Parameters:
    ///   - cardReference: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ cardReference: Deck.CardReference,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(cardReference, format: .cardReference, style: style, locale: locale)
    }

    /// Appends a `Deck.CardReference`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - cardReference: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ cardReference: Deck.CardReference,
        format: Deck.CardReference.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(cardReference)))
    }
}
