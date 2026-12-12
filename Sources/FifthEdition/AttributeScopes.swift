//
//  AttributeScopes.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/12/26.
//

import Foundation

public extension AttributeScopes {
    /// Attributes of text parsed from inline `{@tag ...}` markup.
    ///
    /// Bold, italic, strikethrough and code use the standard `inlinePresentationIntent` attribute, and external
    /// links the standard `link` attribute.
    struct FifthEditionAttributes: AttributeScope {
        /// Color of the text, as a hexadecimal RGB value or the name of a variable beginning `--`.
        public enum ColorAttribute: AttributedStringKey {
            public typealias Value = String
            public static let name = "Color"
        }

        /// Difficulty class that the text gives.
        public enum DifficultyClassAttribute: AttributedStringKey {
            public typealias Value = MarkupDifficultyClass
            public static let name = "MarkupDifficultyClass"
        }

        /// Font of the text, as a family name or the path of a font file.
        public enum FontAttribute: AttributedStringKey {
            public typealias Value = String
            public static let name = "Font"
        }

        /// Footnote attached to the text.
        public enum FootnoteAttribute: AttributedStringKey {
            public typealias Value = MarkupFootnote
            public static let name = "MarkupFootnote"
        }

        /// Color of the highlight behind the text, when not the default.
        public enum HighlightColorAttribute: AttributedStringKey {
            public typealias Value = String
            public static let name = "HighlightColor"
        }

        /// Homebrew modification that the text is.
        public enum HomebrewAttribute: AttributedStringKey {
            public typealias Value = MarkupHomebrew
            public static let name = "MarkupHomebrew"
        }

        /// Fixed label that the text was generated for.
        public enum LabelAttribute: AttributedStringKey {
            public typealias Value = MarkupLabel
            public static let name = "MarkupLabel"
        }

        /// Content that the text refers to.
        public enum ReferenceAttribute: AttributedStringKey {
            public typealias Value = MarkupReference
            public static let name = "MarkupReference"
        }

        /// Dice roll that the text stands for.
        public enum RollAttribute: AttributedStringKey {
            public typealias Value = MarkupRoll
            public static let name = "MarkupRoll"
        }

        /// Styles of the text that have no standard attribute.
        public enum TextStyleAttribute: AttributedStringKey {
            public typealias Value = MarkupTextStyle
            public static let name = "MarkupTextStyle"
        }

        /// Text shown when hovering over the text.
        public enum TooltipAttribute: AttributedStringKey {
            public typealias Value = String
            public static let name = "Tooltip"
        }

        /// Unit that the text was chosen from.
        public enum UnitAttribute: AttributedStringKey {
            public typealias Value = MarkupUnit
            public static let name = "MarkupUnit"
        }

        /// Name of the variable that the text is a placeholder for.
        public enum VariableAttribute: AttributedStringKey {
            public typealias Value = String
            public static let name = "Variable"
        }

        public let color: ColorAttribute
        public let difficultyClass: DifficultyClassAttribute
        public let font: FontAttribute
        public let footnote: FootnoteAttribute
        public let foundation: FoundationAttributes
        public let highlightColor: HighlightColorAttribute
        public let homebrew: HomebrewAttribute
        public let label: LabelAttribute
        public let reference: ReferenceAttribute
        public let roll: RollAttribute
        public let textStyle: TextStyleAttribute
        public let tooltip: TooltipAttribute
        public let unit: UnitAttribute
        public let variable: VariableAttribute
    }

    var fifthEditionAttributes: FifthEditionAttributes.Type {
        FifthEditionAttributes.self
    }
}

public extension AttributeDynamicLookup {
    subscript<T: AttributedStringKey>(dynamicMember _: KeyPath<AttributeScopes.FifthEditionAttributes, T>) -> T {
        self[T.self]
    }
}
