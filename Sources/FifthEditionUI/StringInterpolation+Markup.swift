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

    /// Appends a string containing inline markup.
    ///
    /// Each tag in the string is replaced by its display text, and the styles of the markup are displayed.
    ///
    /// - Parameter markup: String containing markup.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(markup: String) {
        appendInterpolation(markup, format: MarkupDisplayFormatStyle())
    }
}

private typealias Attributes = AttributeScopes.FifthEditionAttributes

/// Converts strings containing inline markup into attributed strings that SwiftUI displays in the styles of the
/// markup.
private struct MarkupDisplayFormatStyle: FormatStyle, Sendable {
    /// Format style to use.
    private(set) var style: MarkupFormatStyle.Attributed = MarkupFormatStyle().attributed

    /// Formats a value, using this style.
    func format(_ value: String) -> AttributedString {
        style.format(value).displayingMarkupStyles()
    }

    /// Modifies the format style to use the specified locale.
    func locale(_ locale: Locale) -> Self {
        var new = self
        new.style = style.locale(locale)
        return new
    }
}

private extension AttributedString {
    /// Returns a copy of the string with attributes that SwiftUI displays for the styles of inline markup.
    ///
    /// Bold, italic, strikethrough, code, and links use standard attributes, which SwiftUI displays already. Of the
    /// styles that have no standard attribute, those that SwiftUI can display are given its attributes here. Double
    /// underline is displayed as a single underline, while the capitalize, comic, and Dungeons & Dragons font styles,
    /// and the font attribute, are not displayed.
    ///
    /// - Returns: Attributed string with the additional attributes.
    func displayingMarkupStyles() -> AttributedString {
        runs.reduce(into: self) { attributed, run in
            let range = run.range
            let textStyle = run[Attributes.TextStyleAttribute.self] ?? []

            // Underline and double underline
            if !textStyle.isDisjoint(with: [.doubleUnderline, .underline]) {
                attributed[range].swiftUI.underlineStyle = .single
            }

            // Superscript and subscript
            if textStyle.contains(.superscript) {
                attributed[range].swiftUI.baselineOffset = 4
            } else if textStyle.contains(.subscript) {
                attributed[range].swiftUI.baselineOffset = -4
            }

            // Sizes, small capitals, and keys
            if let font = Font(markupTextStyle: textStyle) {
                attributed[range].swiftUI.font = font
            }

            // Color, or less prominent text
            if let color = run[Attributes.ColorAttribute.self].flatMap(Color.init(markupColor:)) {
                attributed[range].swiftUI.foregroundColor = color
            } else if !textStyle.isDisjoint(with: [.muted, .note]) {
                attributed[range].swiftUI.foregroundColor = .secondary
            }

            // Highlight
            if textStyle.contains(.highlight) {
                let color = run[Attributes.HighlightColorAttribute.self].flatMap(Color.init(markupColor:))
                attributed[range].swiftUI.backgroundColor = color ?? .yellow.opacity(0.4)
            }
        }
    }
}

private extension Color {
    /// Creates a color from the value of the color attributes of inline markup.
    /// - Parameter markupColor: Three, four, six, or eight hexadecimal digits giving the red, green, blue, and
    ///   optionally alpha components of the color. The name of a color variable has no color here.
    init?(markupColor: String) {
        // Expand each digit of the short form into a pair
        let digits = if markupColor.count <= 4 {
            String(markupColor.flatMap { [$0, $0] })
        } else {
            markupColor
        }

        guard digits.count == 6 || digits.count == 8,
              digits.allSatisfy(\.isHexDigit),
              let value = UInt32(digits, radix: 16)
        else { return nil }

        // Without an alpha component, the color is opaque
        let rgba = if digits.count == 6 { value << 8 | 0xFF } else { value }
        self.init(.sRGB,
                  red: Double(rgba >> 24 & 0xFF) / 255,
                  green: Double(rgba >> 16 & 0xFF) / 255,
                  blue: Double(rgba >> 8 & 0xFF) / 255,
                  opacity: Double(rgba & 0xFF) / 255)
    }
}

private extension Font {
    /// Creates the font that displays the text styles of inline markup.
    /// - Parameter textStyle: Text styles of the markup.
    /// - Returns: `nil` if none of the text styles change the font.
    init?(markupTextStyle textStyle: MarkupTextStyle) {
        // Larger and smaller text, including superscript and subscript
        let sized: Font? = if textStyle.contains(.large) {
            .title3
        } else if !textStyle.isDisjoint(with: [.small, .subscript, .superscript]) {
            .footnote
        } else {
            nil
        }

        if sized == nil, textStyle.isDisjoint(with: [.keyboard, .smallCaps]) {
            return nil
        }

        // Keys and small capitals, in the size chosen
        var font = sized ?? .body
        if textStyle.contains(.keyboard) {
            font = font.monospaced()
        }
        if textStyle.contains(.smallCaps) {
            font = font.smallCaps()
        }

        self = font
    }
}

#Preview {
    ScrollView {
        VStack(alignment: .leading) {
            Text(verbatim: "Intents")
                .font(.headline)
                .padding(.top, 8)
            Text("\(markup: "{@b Bold}, {@i italic}, and {@b {@i bold italic}} text.")")
            Text("\(markup: "{@s Struck through} and {@code code} text.")")

            Text(verbatim: "Styles")
                .font(.headline)
                .padding(.top, 8)
            Text("\(markup: "{@u Underlined}, {@u2 double underlined}, and {@s2 double struck through} text.")")
            Text("\(markup: "The 2{@sup nd} level, and H{@sub 2}O.")")
            Text("\(markup: "Press {@kbd SHIFT} to roll with advantage.")")
            Text("\(markup: "{@note This is a note set apart from the text.}")")
            Text("\(markup: "{@style Small capitals|small-caps} and {@style muted|muted} text.")")
            Text("\(markup: "{@style Small|small} and {@style large|large} text.")")
            Text("\(markup: "{@color Red|ff0000}, {@color green|#080}, and {@color translucent blue|0000ff80} text.")")
            Text("\(markup: "{@highlight Highlighted} and {@highlight orange highlighted|ffa500} text.")")

            Text(verbatim: "Links")
                .font(.headline)
                .padding(.top, 8)
            Text("\(markup: "See {@link the Swift website|https://www.swift.org} for more.")")

            Text(verbatim: "Text Replacements")
                .font(.headline)
                .padding(.top, 8)
            Text("\(markup: "{@atk mw} {@hit 5} to hit, reach 5 ft., one target. {@h}7 ({@damage 1d8 + 3}) slashing.")")
            Text("\(markup: "{@atkr m,r} {@hit 7}, reach 5 ft. or range 60 ft. {@h}10 ({@damage 2d6 + 3}) fire.")")
            Text("\(markup: "{@actSave dex} {@dc 15}, each creature in a 30-foot cone.")")
            Text("\(markup: "{@actSaveFail} 21 ({@damage 6d6}) fire damage. {@actSaveSuccess} Half damage.")")
            Text("\(markup: "{@actTrigger} A creature misses the dragon. {@actResponse} The dragon uses Rend.")")
            Text("\(markup: "Fire Breath {@recharge 5}, with a {@chance 25} chance of smoke.")")
            Text("\(markup: "Roll {@dice 1d20 + 2}, or {@d20 4} with a {@skillCheck stealth 6} check.")")
            Text("\(markup: "The {@creature goblin||goblins} cast {@spell fireball|XPHB}.")")
            Text("\(markup: "The cord is 2 {@unit 2|foot|feet} long.")")

            Text(verbatim: "Stat")
                .font(.headline)
                .padding(.top, 8)
            Stat("Saving Throws", "\(markup: "{@i Advantage} against {@spell charm person|XPHB}")")
                .tint(.statBlock)

            Text(verbatim: "Unknown Tag")
                .font(.headline)
                .padding(.top, 8)
            Text("\(markup: "Text with an {@unknown tag} is shown as written.")")
        }
    }
    .padding()
}
