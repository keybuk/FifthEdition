//
//  ModernOptionalFeatureStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a modern optional feature's stats.
///
/// A ``ModernOptionalFeatureStats`` view displays the types, prerequisites, and cost of a modern optional feature,
/// in the format used in the 2024 5.5e edition books.
///
/// ## Styling
/// The optional feature's name uses the active ``tint(_:)`` color. The `statBlock` color can be used to apply the
/// standard coloring to these elements while still using the primary UI color for the values for higher contrast on
/// a display:
/// ```swift
/// ModernOptionalFeatureStats(feature: feature)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct ModernOptionalFeatureStats: View {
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
        VStack(alignment: .leading) {
            Text("\(feature.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontWeight(.bold)
                .foregroundStyle(.tint)

            Text("\(feature.types, style: markupStyle, locale: locale)", bundle: .module)
                .foregroundStyle(Color.secondary)
                .italic()

            if !feature.prerequisites.isEmpty {
                let prerequisites = Text(
                    "\(feature.prerequisites, style: markupStyle, locale: locale)",
                    bundle: .module,
                )
                Text("Prerequisite: \(prerequisites)", bundle: .module)
                    .foregroundStyle(Color.secondary)
                    .italic()
            }

            if let cost = feature.cost {
                Text("Cost: \(cost, style: markupStyle, locale: locale)", bundle: .module)
                    .foregroundStyle(Color.secondary)
                    .italic()
            }
        }
        .idealHeight()
    }
}

#Preview {
    let feature = OptionalFeature(
        name: "Heightened Spell",
        source: "XPHB",
        types: [.metamagic],
        prerequisites: [Prerequisite(level: 2)],
        cost: ResourceCost("Sorcery Point", amount: 2...2),
        entries: [],
    )

    ScrollView {
        ModernOptionalFeatureStats(feature: feature)
            .tint(.statBlock)
            .padding()
    }
}
