//
//  StringInterpolation+Markup.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.
    //
    // The style is taken both as `some MarkupStyle`, so that `.default` can be written, and as `any MarkupStyle`, so
    // that the value of the environment can be passed. The latter is preferred when both would do.

    /// Appends a string containing inline markup, displayed in a markup style.
    ///
    /// Each tag in the string is replaced by its display text. An interpolation cannot read the environment, so a
    /// view passes the style set by ``SwiftUICore/View/markupStyle(_:)``, and its locale:
    /// ```swift
    /// @Environment(\.locale) private var locale
    /// @Environment(\.markupStyle) private var markupStyle
    ///
    /// var body: some View {
    ///     Text("\(markup: string, style: markupStyle, locale: locale)")
    /// }
    /// ```
    ///
    /// - Parameters:
    ///   - markup: String containing markup.
    ///   - style: Markup style to display the markup in, usually that of the environment.
    ///   - locale: Locale to use for the display text of tags.
    @_disfavoredOverload
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(markup: String, style: some MarkupStyle, locale: Locale = .autoupdatingCurrent) {
        appendInterpolation(style.resolve(MarkupFormatStyle(locale: locale).attributed.format(markup)))
    }

    /// Appends a string containing inline markup, displayed in a markup style.
    ///
    /// Each tag in the string is replaced by its display text. An interpolation cannot read the environment, so a
    /// view passes the style set by ``SwiftUICore/View/markupStyle(_:)``, and its locale:
    /// ```swift
    /// @Environment(\.locale) private var locale
    /// @Environment(\.markupStyle) private var markupStyle
    ///
    /// var body: some View {
    ///     Text("\(markup: string, style: markupStyle, locale: locale)")
    /// }
    /// ```
    ///
    /// - Parameters:
    ///   - markup: String containing markup.
    ///   - style: Markup style to display the markup in, usually that of the environment.
    ///   - locale: Locale to use for the display text of tags.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(markup: String, style: any MarkupStyle, locale: Locale = .autoupdatingCurrent) {
        appendInterpolation(style.resolve(MarkupFormatStyle(locale: locale).attributed.format(markup)))
    }
}

#Preview {
    ScrollView {
        VStack(alignment: .leading) {
            Text(verbatim: "Intents")
                .font(.headline)
                .padding(.top, 8)
            Text("\(markup: "{@b Bold}, {@i italic}, and {@b {@i bold italic}} text.", style: .default)")
            Text("\(markup: "{@s Struck through} and {@code code} text.", style: .default)")

            Text(verbatim: "Styles")
                .font(.headline)
                .padding(.top, 8)
            Text(
                "\(markup: "{@u Underlined}, {@u2 double underlined}, and {@s2 double struck through} text.", style: .default)",
            )
            Text("\(markup: "The 2{@sup nd} level, and H{@sub 2}O.", style: .default)")
            Text("\(markup: "Press {@kbd SHIFT} to roll with advantage.", style: .default)")
            Text("\(markup: "{@note This is a note set apart from the text.}", style: .default)")
            Text("\(markup: "{@style Small capitals|small-caps} and {@style muted|muted} text.", style: .default)")
            Text("\(markup: "{@style Small|small} and {@style large|large} text.", style: .default)")
            Text(
                "\(markup: "{@color Red|ff0000}, {@color green|#080}, and {@color translucent blue|0000ff80} text.", style: .default)",
            )
            Text(
                "\(markup: "{@highlight Highlighted} and {@highlight orange highlighted|ffa500} text.", style: .default)",
            )

            Text(verbatim: "Links")
                .font(.headline)
                .padding(.top, 8)
            Text("\(markup: "See {@link the Swift website|https://www.swift.org} for more.", style: .default)")

            Text(verbatim: "Text Replacements")
                .font(.headline)
                .padding(.top, 8)
            Text(
                "\(markup: "{@atk mw} {@hit 5} to hit, reach 5 ft., one target. {@h}7 ({@damage 1d8 + 3}) slashing.", style: .default)",
            )
            Text(
                "\(markup: "{@atkr m,r} {@hit 7}, reach 5 ft. or range 60 ft. {@h}10 ({@damage 2d6 + 3}) fire.", style: .default)",
            )
            Text("\(markup: "{@actSave dex} {@dc 15}, each creature in a 30-foot cone.", style: .default)")
            Text(
                "\(markup: "{@actSaveFail} 21 ({@damage 6d6}) fire damage. {@actSaveSuccess} Half damage.", style: .default)",
            )
            Text(
                "\(markup: "{@actTrigger} A creature misses the dragon. {@actResponse} The dragon uses Rend.", style: .default)",
            )
            Text("\(markup: "Fire Breath {@recharge 5}, with a {@chance 25} chance of smoke.", style: .default)")
            Text(
                "\(markup: "Roll {@dice 1d20 + 2}, or {@d20 4} with a {@skillCheck stealth 6} check.", style: .default)",
            )
            Text("\(markup: "The {@creature goblin||goblins} cast {@spell fireball|XPHB}.", style: .default)")
            Text("\(markup: "The cord is 2 {@unit 2|foot|feet} long.", style: .default)")

            Text(verbatim: "Stat")
                .font(.headline)
                .padding(.top, 8)
            Stat("Saving Throws", "\(markup: "{@i Advantage} against {@spell charm person|XPHB}", style: .default)")
                .tint(.statBlock)

            Text(verbatim: "Markup Style")
                .font(.headline)
                .padding(.top, 8)
            Text(markup: "Text created from {@b markup} in a style.", style: .default)

            Text(verbatim: "Unknown Tag")
                .font(.headline)
                .padding(.top, 8)
            Text("\(markup: "Text with an {@unknown tag} is shown as written.", style: .default)")
        }
    }
    .padding()
}
