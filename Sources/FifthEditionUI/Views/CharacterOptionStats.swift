//
//  CharacterOptionStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a character option's stats in the format of its edition.
///
/// A ``CharacterOptionStats`` view displays a character option's stats with ``ModernCharacterOptionStats`` for the
/// modern 5.5e (2024) edition, or with ``LegacyCharacterOptionStats`` for the legacy 5e (2014) edition.
///
/// The edition is the one inferred from the character option unless another is given, so an app can present every
/// character option in the format of one edition:
/// ```swift
/// CharacterOptionStats(option: option, edition: .modern)
/// ```
///
/// ## Styling
/// The character option's name uses the active ``tint(_:)`` color. The `statBlock` color can be used to apply the
/// standard coloring to these elements while still using the primary UI color for the values for higher contrast on
/// a display:
/// ```swift
/// CharacterOptionStats(option: option)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct CharacterOptionStats: View {
    /// Character option to display.
    private let option: CharacterOption

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a character option's stats.
    ///
    /// - Parameters:
    ///   - option: Character option to display.
    ///   - edition: Edition whose format to display the character option in, or `nil` for the edition inferred from the
    ///     character option.
    public init(option: CharacterOption, edition: Edition? = nil) {
        self.option = option
        self.edition = edition
    }

    public var body: some View {
        switch edition ?? option.inferredEdition {
        case .legacy: LegacyCharacterOptionStats(option: option)
        case .modern: ModernCharacterOptionStats(option: option)
        }
    }
}

#Preview("Inferred (Modern)") {
    let option = CharacterOption(
        name: "Gift of the Protector",
        source: "HB",
        types: [.supernaturalGift],
        prerequisites: [Prerequisite(level: 4)],
        entries: [],
    )

    ScrollView {
        CharacterOptionStats(option: option)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let option = CharacterOption(
        name: "Gift of the Protector",
        source: "MOT",
        reprintedAs: ["Gift of the Protector|HB"],
        types: [.supernaturalGift],
        prerequisites: [Prerequisite(level: 4)],
        entries: [],
    )

    ScrollView {
        CharacterOptionStats(option: option)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let option = CharacterOption(
        name: "Gift of the Protector",
        source: "MOT",
        reprintedAs: ["Gift of the Protector|HB"],
        types: [.supernaturalGift],
        prerequisites: [Prerequisite(level: 4)],
        entries: [],
    )

    ScrollView {
        CharacterOptionStats(option: option, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let option = CharacterOption(
        name: "Gift of the Protector",
        source: "HB",
        types: [.supernaturalGift],
        prerequisites: [Prerequisite(level: 4)],
        entries: [],
    )

    ScrollView {
        CharacterOptionStats(option: option, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}
