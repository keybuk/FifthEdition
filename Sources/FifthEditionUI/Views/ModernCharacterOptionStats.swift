//
//  ModernCharacterOptionStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a modern character option's stats.
///
/// A ``ModernCharacterOptionStats`` view displays the types and prerequisites of a modern character option, in the
/// format used in the 2024 5.5e edition books.
///
/// ## Styling
/// The character option's name uses the active ``tint(_:)`` color. The `statBlock` color can be used to apply the
/// standard coloring to these elements while still using the primary UI color for the values for higher contrast on
/// a display:
/// ```swift
/// ModernCharacterOptionStats(option: option)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct ModernCharacterOptionStats: View {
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
        VStack(alignment: .leading) {
            Text("\(option.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontWeight(.bold)
                .foregroundStyle(.tint)

            Text("\(option.types, style: markupStyle, locale: locale)", bundle: .module)
                .foregroundStyle(Color.secondary)
                .italic()

            if !option.prerequisites.isEmpty {
                let prerequisites = Text(
                    "\(option.prerequisites, style: markupStyle, locale: locale)",
                    bundle: .module,
                )
                Text("Prerequisite: \(prerequisites)", bundle: .module)
                    .foregroundStyle(Color.secondary)
                    .italic()
            }
        }
        .idealHeight()
    }
}

#Preview {
    let option = CharacterOption(
        name: "Gift of the Protector",
        source: "HB",
        types: [.supernaturalGift],
        prerequisites: [Prerequisite(level: 4)],
        entries: [],
    )

    ScrollView {
        ModernCharacterOptionStats(option: option)
            .tint(.statBlock)
            .padding()
    }
}
