//
//  StringInterpolation+Reward.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: Reward.RewardType

    /// Appends a formatted `Reward.RewardType`.
    ///
    /// - Parameters:
    ///   - rewardType: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ rewardType: Reward.RewardType,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(rewardType, format: .rewardType, style: style, locale: locale)
    }

    /// Appends a `Reward.RewardType`, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - rewardType: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ rewardType: Reward.RewardType,
        format: Reward.RewardType.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(rewardType)))
    }
}
