//
//  BackgroundStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a background's stats in the format of its edition.
///
/// A ``BackgroundStats`` view displays a background's stats with ``ModernBackgroundStats`` for the modern 5.5e
/// (2024) edition, or with ``LegacyBackgroundStats`` for the legacy 5e (2014) edition.
///
/// The edition is the one inferred from the background unless another is given, so an app can present every
/// background in the format of one edition:
/// ```swift
/// BackgroundStats(background: background, edition: .modern)
/// ```
///
/// ## Styling
/// The background's name uses the active ``tint(_:)`` color. The `statBlock` color can be used to apply the standard
/// coloring to these elements while still using the primary UI color for the values for higher contrast on a
/// display:
/// ```swift
/// BackgroundStats(background: background)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct BackgroundStats: View {
    /// Background to display.
    private let background: Background

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a background's stats.
    ///
    /// - Parameters:
    ///   - background: Background to display.
    ///   - edition: Edition whose format to display the background in, or `nil` for the edition inferred from the
    ///     background.
    public init(background: Background, edition: Edition? = nil) {
        self.background = background
        self.edition = edition
    }

    public var body: some View {
        switch edition ?? background.inferredEdition {
        case .legacy: LegacyBackgroundStats(background: background)
        case .modern: ModernBackgroundStats(background: background)
        }
    }
}

#Preview("Inferred (Modern)") {
    let background = Background(
        name: "Knight of Solamnia",
        source: "HB",
        edition: .modern,
        prerequisites: [Prerequisite(campaigns: [.dragonlance])],
        entries: [],
    )

    ScrollView {
        BackgroundStats(background: background)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let background = Background(
        name: "Knight of Solamnia",
        source: "DSotDQ",
        prerequisites: [Prerequisite(campaigns: [.dragonlance])],
        entries: [],
    )

    ScrollView {
        BackgroundStats(background: background)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let background = Background(
        name: "Knight of Solamnia",
        source: "DSotDQ",
        prerequisites: [Prerequisite(campaigns: [.dragonlance])],
        entries: [],
    )

    ScrollView {
        BackgroundStats(background: background, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let background = Background(
        name: "Knight of Solamnia",
        source: "HB",
        edition: .modern,
        prerequisites: [Prerequisite(campaigns: [.dragonlance])],
        entries: [],
    )

    ScrollView {
        BackgroundStats(background: background, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}
