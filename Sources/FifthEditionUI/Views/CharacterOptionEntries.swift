//
//  CharacterOptionEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a character option's description.
///
/// A ``CharacterOptionEntries`` view displays the part of a character option beneath its stats, which describes it.
/// A feature that takes the place of the one from a background starts by saying so.
///
/// Together with ``CharacterOptionStats`` it makes a complete character option:
/// ```swift
/// VStack(alignment: .leading) {
///     CharacterOptionStats(option: option)
///     CharacterOptionEntries(option: option)
/// }
/// .tint(.statBlock)
/// ```
///
/// The books of both editions display a character option's description in the same format, so the edition is
/// accepted for consistency with ``CharacterOptionStats`` and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct CharacterOptionEntries: View {
    /// Character option to display.
    private let option: CharacterOption

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a character option's description.
    ///
    /// - Parameters:
    ///   - option: Character option to display.
    ///   - edition: Edition whose format to display the character option in, or `nil` for the edition
    ///     inferred from the character option; ignored, since both editions use the same format.
    public init(option: CharacterOption, edition: Edition? = nil) {
        self.option = option
        self.edition = edition
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if option.types.contains(.replacementFeature) {
                Text("You may replace the standard feature of your background with this feature.", bundle: .module)
                    .foregroundStyle(Color.secondary)
                    .italic()
            }

            EntryView(option.entries)
                .entryDepth(.inline)
        }
        .idealHeight()
        .padding(.top, 8)
    }
}

#Preview {
    let option = CharacterOption(
        name: "Feature: Fallen from Grace",
        source: "VRGR",
        types: [.replacementFeature],
        entries: [
            "You know how to survive among people who would rather not know you.",
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            CharacterOptionStats(option: option)
            CharacterOptionEntries(option: option)
        }
        .tint(.statBlock)
        .padding()
    }
}
