//
//  LegendaryGroupEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a legendary group's description.
///
/// A ``LegendaryGroupEntries`` view displays the lair actions, regional effects, and mythic encounter of a legendary
/// creature, each under a heading as in a stat block. Those that it has none of are left out.
///
/// The books of both editions display a legendary group's description in the same format, so the edition is accepted
/// for consistency with other views and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct LegendaryGroupEntries: View {
    /// Legendary group to display.
    private let legendaryGroup: LegendaryGroup

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a legendary group's description.
    ///
    /// - Parameters:
    ///   - legendaryGroup: Legendary group to display.
    ///   - edition: Edition whose format to display the legendary group in, or `nil` for the edition
    ///     inferred from the legendary group; ignored, since both editions use the same format.
    public init(legendaryGroup: LegendaryGroup, edition: Edition? = nil) {
        self.legendaryGroup = legendaryGroup
        self.edition = edition
    }

    public var body: some View {
        VStack(alignment: .leading) {
            CreatureSection("Lair Actions", entries: legendaryGroup.lairActions)
            CreatureSection("Regional Effects", entries: legendaryGroup.regionalEffects)
            CreatureSection("As a Mythic Encounter", entries: legendaryGroup.mythicEncounter)
        }
        .idealHeight()
        .entryDepth(.inline)
    }
}

#Preview {
    let legendaryGroup = LegendaryGroup(
        "Red Dragon",
        source: "MM",
        lairActions: [
            "On initiative count 20 (losing initiative ties), the dragon takes a lair action:",
            .list(.init(items: [
                "Magma erupts from a point on the ground the dragon can see within 120 feet of it.",
                "A tremor shakes the lair in a 60-foot radius around the dragon.",
            ])),
        ],
        regionalEffects: [
            .list(.init(items: ["Small earthquakes are common within 6 miles of the dragon's lair."])),
            "If the dragon dies, these effects fade over the course of {@dice 1d10} days.",
        ],
    )

    ScrollView {
        LegendaryGroupEntries(legendaryGroup: legendaryGroup)
            .tint(.statBlock)
            .padding()
    }
}
