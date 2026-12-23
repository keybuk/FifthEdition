//
//  StringInterpolation+Rules.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: Language.LanguageType

    /// Appends a formatted ``FifthEdition/Language/LanguageType``.
    ///
    /// - Parameters:
    ///   - languageType: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ languageType: Language.LanguageType,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(languageType, format: .languageType, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Language/LanguageType``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - languageType: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ languageType: Language.LanguageType,
        format: Language.LanguageType.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(languageType)))
    }

    // MARK: Rule.RuleType

    /// Appends a formatted ``FifthEdition/Rule/RuleType``.
    ///
    /// - Parameters:
    ///   - ruleType: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ ruleType: Rule.RuleType,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(ruleType, format: .ruleType, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Rule/RuleType``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - ruleType: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ ruleType: Rule.RuleType,
        format: Rule.RuleType.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(ruleType)))
    }

    // MARK: UID

    // An identifier doesn't say what kind of content it is for, so there is no interpolation without a format style.

    /// Appends a ``FifthEdition/UID``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - uid: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ uid: UID,
        format: UID.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(uid)))
    }

    /// Appends a collection of ``FifthEdition/UID`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - uids: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ uids: C,
        format: UID.ListFormatStyle<C>,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == UID
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(uids)))
    }
}

#Preview {
    let action: UID = "Shove Aside|DMG"
    let actions: [UID] = ["Attack|PHB", "Grapple|PHB"]

    VStack(alignment: .leading) {
        Text("\(Language.LanguageType.exotic, style: .default)")
        Text("\(Rule.RuleType.optional, style: .default)")
        Text("\(action, format: .uid(.action), style: .default)")
        Text("\(actions, format: .uids(.action), style: .default)")
    }
    .padding()
}
