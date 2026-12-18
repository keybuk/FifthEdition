//
//  MarkupStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

/// A type that decides how inline markup is displayed.
///
/// Parsing a string containing markup gives an attributed string where each run has the attributes of the
/// `FifthEdition` attribute scope. SwiftUI displays the standard attributes among them, such as bold, italic, and
/// links, and ignores the rest. A markup style resolves the remaining attributes into ones that SwiftUI displays.
///
/// Views that display markup use the style from the environment, set with ``SwiftUICore/View/markupStyle(_:)``:
/// ```swift
/// EntryView(entries)
///     .markupStyle(.default)
/// ```
///
/// To display markup differently, create a type that conforms to the protocol. A style that only changes how some
/// runs are displayed can resolve the markup with ``DefaultMarkupStyle`` first:
/// ```swift
/// struct MaterialPlaneMarkupStyle: MarkupStyle {
///     func resolve(_ markup: AttributedString) -> AttributedString {
///         var resolved = DefaultMarkupStyle().resolve(markup)
///         for run in resolved.runs where run[AttributeScopes.FifthEditionAttributes.RollAttribute.self] != nil {
///             resolved[run.range].swiftUI.foregroundColor = .accentColor
///         }
///         return resolved
///     }
/// }
///
/// extension MarkupStyle where Self == MaterialPlaneMarkupStyle {
///     static var materialPlane: Self { .init() }
/// }
/// ```
public protocol MarkupStyle: Sendable {
    /// Resolves the attributes of parsed markup into those that SwiftUI displays.
    /// - Parameter markup: Attributed string with the attributes of inline markup.
    /// - Returns: Attributed string to display.
    func resolve(_ markup: AttributedString) -> AttributedString
}

/// The default markup style.
///
/// Bold, italic, strikethrough, code, and links are parsed into standard attributes, which SwiftUI displays already.
/// This style resolves these attributes of the `FifthEdition` attribute scope:
///
/// | Attribute | Formatting applied |
/// | --- | --- |
/// | `color` | Foreground color, when the value is hexadecimal digits; the name of a color variable has no color. |
/// | `highlightColor` | Background color of text with the `highlight` text style, in place of yellow. |
/// | `textStyle` | See the table that follows. |
///
/// For each ``FifthEdition/MarkupTextStyle`` in the `textStyle` attribute:
///
/// | Text style | Formatting applied |
/// | --- | --- |
/// | `doubleUnderline` | Single underline, since SwiftUI has no double underline. |
/// | `highlight` | Background in the `highlightColor`, or translucent yellow. |
/// | `keyboard` | Monospaced font. |
/// | `large` | Title 3 font. |
/// | `muted` | Secondary foreground color, unless the run has a `color`. |
/// | `note` | Secondary foreground color, unless the run has a `color`. |
/// | `small` | Footnote font. |
/// | `smallCaps` | Small capitals. |
/// | `subscript` | Footnote font, lowered below the baseline. |
/// | `superscript` | Footnote font, raised above the baseline. |
/// | `underline` | Single underline. |
///
/// Every other attribute is left as it is and has no formatting, including the `font` attribute, the remaining
/// text styles such as capitalize, comic, and the Dungeons & Dragons fonts, and the attributes of references and
/// rolls.
public struct DefaultMarkupStyle: MarkupStyle {
    /// Creates the default markup style.
    public init() {}

    /// Resolves the attributes of parsed markup into those that SwiftUI displays.
    /// - Parameter markup: Attributed string with the attributes of inline markup.
    /// - Returns: Attributed string to display.
    public func resolve(_ markup: AttributedString) -> AttributedString {
        markup.runs.reduce(into: markup) { attributed, run in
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

public extension MarkupStyle where Self == DefaultMarkupStyle {
    /// The default markup style.
    static var `default`: Self {
        .init()
    }
}

public extension EnvironmentValues {
    /// Style that decides how inline markup is displayed.
    @SwiftUI.Entry var markupStyle: any MarkupStyle = DefaultMarkupStyle()
}

public extension View {
    /// Sets the style for inline markup within this view.
    /// - Parameter style: Markup style to use.
    func markupStyle(_ style: some MarkupStyle) -> some View {
        environment(\.markupStyle, style)
    }
}

public extension Text {
    // The style is taken both as `some MarkupStyle`, so that `.default` can be written, and as `any MarkupStyle`, so
    // that the value of the environment can be passed. The latter is preferred when both would do.

    /// Creates a text view that displays a string containing inline markup in a markup style.
    ///
    /// Each tag in the string is replaced by its display text.
    ///
    /// - Parameters:
    ///   - markup: String containing markup.
    ///   - style: Markup style to display the markup in, usually that of the environment.
    ///   - locale: Locale to use for the display text of tags.
    @_disfavoredOverload
    init(markup: String, style: some MarkupStyle, locale: Locale = .autoupdatingCurrent) {
        let attributed = MarkupFormatStyle(locale: locale).attributed.format(markup)
        self.init(style.resolve(attributed))
    }

    /// Creates a text view that displays a string containing inline markup in a markup style.
    ///
    /// Each tag in the string is replaced by its display text.
    ///
    /// - Parameters:
    ///   - markup: String containing markup.
    ///   - style: Markup style to display the markup in, usually that of the environment.
    ///   - locale: Locale to use for the display text of tags.
    init(markup: String, style: any MarkupStyle, locale: Locale = .autoupdatingCurrent) {
        let attributed = MarkupFormatStyle(locale: locale).attributed.format(markup)
        self.init(style.resolve(attributed))
    }
}

private typealias Attributes = AttributeScopes.FifthEditionAttributes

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
