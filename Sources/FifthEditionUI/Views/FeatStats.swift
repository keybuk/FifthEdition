//
//  FeatStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a feat's stats in the format of its edition.
///
/// A ``FeatStats`` view displays a feat's stats with ``ModernFeatStats`` for the modern 5.5e (2024) edition, or with
/// ``LegacyFeatStats`` for the legacy 5e (2014) edition.
///
/// The edition is the one inferred from the feat unless another is given, so an app can present every feat in the
/// format of one edition:
/// ```swift
/// FeatStats(feat: feat, edition: .modern)
/// ```
///
/// ## Styling
/// The feat's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be used
/// to apply the standard coloring to these elements while still using the primary UI color for the values for higher
/// contrast on a display:
/// ```swift
/// FeatStats(feat: feat)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct FeatStats: View {
    /// Feat to display.
    private let feat: Feat

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a feat's stats.
    ///
    /// - Parameters:
    ///   - feat: Feat to display.
    ///   - edition: Edition whose format to display the feat in, or `nil` for the edition inferred from the feat.
    public init(feat: Feat, edition: Edition? = nil) {
        self.feat = feat
        self.edition = edition
    }

    public var body: some View {
        switch edition ?? feat.inferredEdition {
        case .legacy: LegacyFeatStats(feat: feat)
        case .modern: ModernFeatStats(feat: feat)
        }
    }
}

#Preview("Inferred (Modern)") {
    let feat = Feat(
        name: "Great Weapon Master",
        source: "XPHB",
        category: .general,
        prerequisites: [Prerequisite(level: 4, abilities: [[.strength: 13]])],
    )

    ScrollView {
        FeatStats(feat: feat)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let feat = Feat(
        name: "Great Weapon Master",
        source: "PHB",
        reprintedAs: ["Great Weapon Master|XPHB"],
        prerequisites: [Prerequisite(level: 4, abilities: [[.strength: 13]])],
    )

    ScrollView {
        FeatStats(feat: feat)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let feat = Feat(
        name: "Great Weapon Master",
        source: "PHB",
        reprintedAs: ["Great Weapon Master|XPHB"],
        prerequisites: [Prerequisite(level: 4, abilities: [[.strength: 13]])],
    )

    ScrollView {
        FeatStats(feat: feat, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let feat = Feat(
        name: "Great Weapon Master",
        source: "XPHB",
        category: .general,
        prerequisites: [Prerequisite(level: 4, abilities: [[.strength: 13]])],
    )

    ScrollView {
        FeatStats(feat: feat, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}
