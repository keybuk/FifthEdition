//
//  OptionalFeatureStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying an optional feature's stats in the format of its edition.
///
/// A ``OptionalFeatureStats`` view displays an optional feature's stats with ``ModernOptionalFeatureStats`` for the
/// modern 5.5e (2024) edition, or with ``LegacyOptionalFeatureStats`` for the legacy 5e (2014) edition.
///
/// The edition is the one inferred from the optional feature unless another is given, so an app can present every
/// optional feature in the format of one edition:
/// ```swift
/// OptionalFeatureStats(feature: feature, edition: .modern)
/// ```
///
/// ## Styling
/// The optional feature's name uses the active ``tint(_:)`` color. The `statBlock` color can be used to apply the
/// standard coloring to these elements while still using the primary UI color for the values for higher contrast on
/// a display:
/// ```swift
/// OptionalFeatureStats(feature: feature)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct OptionalFeatureStats: View {
    /// Optional feature to display.
    private let feature: OptionalFeature

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of an optional feature's stats.
    ///
    /// - Parameters:
    ///   - feature: Optional feature to display.
    ///   - edition: Edition whose format to display the optional feature in, or `nil` for the edition inferred from the
    ///     optional feature.
    public init(feature: OptionalFeature, edition: Edition? = nil) {
        self.feature = feature
        self.edition = edition
    }

    public var body: some View {
        switch edition ?? feature.inferredEdition {
        case .legacy: LegacyOptionalFeatureStats(feature: feature)
        case .modern: ModernOptionalFeatureStats(feature: feature)
        }
    }
}

#Preview("Inferred (Modern)") {
    let feature = OptionalFeature(
        name: "Heightened Spell",
        source: "XPHB",
        types: [.metamagic],
        prerequisites: [Prerequisite(level: 2)],
        cost: ResourceCost("Sorcery Point", amount: 2...2),
        entries: [],
    )

    ScrollView {
        OptionalFeatureStats(feature: feature)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let feature = OptionalFeature(
        name: "Heightened Spell",
        source: "PHB",
        reprintedAs: ["Heightened Spell|XPHB"],
        types: [.metamagic],
        prerequisites: [Prerequisite(level: 2)],
        cost: ResourceCost("Sorcery Point", amount: 2...2),
        entries: [],
    )

    ScrollView {
        OptionalFeatureStats(feature: feature)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let feature = OptionalFeature(
        name: "Heightened Spell",
        source: "PHB",
        reprintedAs: ["Heightened Spell|XPHB"],
        types: [.metamagic],
        prerequisites: [Prerequisite(level: 2)],
        cost: ResourceCost("Sorcery Point", amount: 2...2),
        entries: [],
    )

    ScrollView {
        OptionalFeatureStats(feature: feature, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let feature = OptionalFeature(
        name: "Heightened Spell",
        source: "XPHB",
        types: [.metamagic],
        prerequisites: [Prerequisite(level: 2)],
        cost: ResourceCost("Sorcery Point", amount: 2...2),
        entries: [],
    )

    ScrollView {
        OptionalFeatureStats(feature: feature, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}
