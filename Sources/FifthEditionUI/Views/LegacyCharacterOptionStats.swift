//
//  LegacyCharacterOptionStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a legacy character option's stats.
///
/// A ``LegacyCharacterOptionStats`` view displays the types and prerequisites of a legacy character option, in the
/// format used in the 2014 5e edition books.
///
/// ## Styling
/// The character option's name uses the active ``tint(_:)`` color. The `statBlock` color can be used to apply the
/// standard coloring to these elements while still using the primary UI color for the values for higher contrast on
/// a display:
/// ```swift
/// LegacyCharacterOptionStats(option: option)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct LegacyCharacterOptionStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Character option to display.
    private let option: CharacterOption

    /// Creates a view of a character option's stats.
    ///
    /// - Parameter option: Character option to display.
    public init(option: CharacterOption) {
        self.option = option
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("\(option.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontDesign(.serif)
                .fontWeight(.semibold)
                .foregroundStyle(.tint)

            Text("\(option.types, style: markupStyle, locale: locale)", bundle: .module)
                .foregroundStyle(Color.primary)
                .italic()

            if !option.prerequisites.isEmpty {
                let prerequisites = Text(
                    "\(option.prerequisites, format: .prerequisites(memberStyle: .prerequisite(case: .lowercased, kind: .hidden, level: .ordinal, minimum: .spelledOut, training: .proficiency)), style: markupStyle, locale: locale)",
                    bundle: .module,
                )
                Text("Prerequisite: \(prerequisites)", bundle: .module)
                    .foregroundStyle(Color.primary)
                    .italic()
            }
        }
        .idealHeight()
    }
}

#Preview {
    let option = CharacterOption(
        name: "Gift of the Protector",
        source: "MOT",
        reprintedAs: ["Gift of the Protector|HB"],
        types: [.supernaturalGift],
        prerequisites: [Prerequisite(level: 4)],
        entries: [],
    )

    ScrollView {
        LegacyCharacterOptionStats(option: option)
            .tint(.statBlock)
            .padding()
    }
}
