//
//  LegacyOptionalFeatureStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a legacy optional feature's stats.
///
/// A ``LegacyOptionalFeatureStats`` view displays the types, prerequisites, and cost of a legacy optional feature,
/// in the format used in the 2014 5e edition books.
///
/// ## Styling
/// The optional feature's name uses the active ``tint(_:)`` color. The `statBlock` color can be used to apply the
/// standard coloring to these elements while still using the primary UI color for the values for higher contrast on
/// a display:
/// ```swift
/// LegacyOptionalFeatureStats(feature: feature)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct LegacyOptionalFeatureStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Optional feature to display.
    private let feature: OptionalFeature

    /// Creates a view of an optional feature's stats.
    ///
    /// - Parameter feature: Optional feature to display.
    public init(feature: OptionalFeature) {
        self.feature = feature
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("\(feature.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontDesign(.serif)
                .fontWeight(.semibold)
                .foregroundStyle(.tint)

            Text("\(feature.types, style: markupStyle, locale: locale)", bundle: .module)
                .foregroundStyle(Color.primary)
                .italic()

            if !feature.prerequisites.isEmpty {
                let prerequisites = Text(
                    "\(feature.prerequisites, format: .prerequisites(memberStyle: .prerequisite(case: .lowercased, kind: .hidden, level: .ordinal, minimum: .spelledOut, training: .proficiency)), style: markupStyle, locale: locale)",
                    bundle: .module,
                )
                Text("Prerequisite: \(prerequisites)", bundle: .module)
                    .foregroundStyle(Color.primary)
                    .italic()
            }

            if let cost = feature.cost {
                Text("Cost: \(cost, style: markupStyle, locale: locale)", bundle: .module)
                    .foregroundStyle(Color.primary)
                    .italic()
            }
        }
        .idealHeight()
    }
}

#Preview {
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
        LegacyOptionalFeatureStats(feature: feature)
            .tint(.statBlock)
            .padding()
    }
}
