//
//  OptionalFeatureEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying an optional feature's description.
///
/// A ``OptionalFeatureEntries`` view displays the part of an optional feature beneath its stats, which describes
/// what it does.
///
/// Together with ``OptionalFeatureStats`` it makes a complete optional feature:
/// ```swift
/// VStack(alignment: .leading) {
///     OptionalFeatureStats(feature: feature)
///     OptionalFeatureEntries(feature: feature)
/// }
/// .tint(.statBlock)
/// ```
///
/// The books of both editions display an optional feature's description in the same format, so the edition is
/// accepted for consistency with ``OptionalFeatureStats`` and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct OptionalFeatureEntries: View {
    /// Optional feature to display.
    private let feature: OptionalFeature

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of an optional feature's description.
    ///
    /// - Parameters:
    ///   - feature: Optional feature to display.
    ///   - edition: Edition whose format to display the optional feature in, or `nil` for the edition
    ///     inferred from the optional feature; ignored, since both editions use the same format.
    public init(feature: OptionalFeature, edition: Edition? = nil) {
        self.feature = feature
        self.edition = edition
    }

    public var body: some View {
        EntryView(feature.entries)
            .entryDepth(.inline)
            .padding(.top, 8)
    }
}

#Preview {
    let feature = OptionalFeature(
        name: "Heightened Spell",
        source: "XPHB",
        types: [.metamagic],
        prerequisites: [Prerequisite(level: 2)],
        cost: ResourceCost("Sorcery Point", amount: 2...2),
        entries: [
            "When you cast a spell that forces a creature to make a saving throw, you can spend 2 Sorcery Points to give one target of the spell {@variantrule Disadvantage|XPHB} on saves against the spell.",
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            OptionalFeatureStats(feature: feature)
            OptionalFeatureEntries(feature: feature)
        }
        .tint(.statBlock)
        .padding()
    }
}
