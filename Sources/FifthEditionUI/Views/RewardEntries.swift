//
//  RewardEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

/// View displaying a reward's description.
///
/// A ``RewardEntries`` view displays the description of a reward, followed by the facilities of a bastion to read
/// about.
///
/// Together with ``RewardStats`` it makes a complete reward:
/// ```swift
/// VStack(alignment: .leading) {
///     RewardStats(reward: reward)
///     RewardEntries(reward: reward)
/// }
/// .tint(.statBlock)
/// ```
///
/// Both editions display a reward's description in the same format, so the edition is accepted for consistency with
/// ``RewardStats`` and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct RewardEntries: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Reward to display.
    private let reward: Reward

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a reward's description.
    ///
    /// - Parameters:
    ///   - reward: Reward to display.
    ///   - edition: Edition whose format to display the reward in, or `nil` for the edition inferred from the reward;
    ///     ignored, since both editions use the same format.
    public init(reward: Reward, edition: Edition? = nil) {
        self.reward = reward
        self.edition = edition
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            EntryView(reward.entries)
                .entryDepth(.inline)

            if !reward.seeAlsoFacilities.isEmpty {
                Text(
                    "See also: \(reward.seeAlsoFacilities, format: .uids(.bastionFacility, case: .capitalized), style: markupStyle, locale: locale).",
                    bundle: .module,
                )
                .foregroundStyle(Color.secondary)
                .italic()
            }
        }
        .padding(.top, 8)
        .idealHeight()
    }
}

#Preview {
    let reward = Reward(
        name: "Blessing of Health",
        source: "DMG",
        type: .blessing,
        entries: [
            "Your Constitution score increases by 2, up to a maximum of 22, and you never catch a cold.",
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            RewardStats(reward: reward)
            RewardEntries(reward: reward)
        }
        .tint(.statBlock)
        .padding()
    }
}

#Preview("See Also") {
    let reward = Reward(
        name: "Charm of Darkvision",
        source: "XDMG",
        type: .charm,
        entries: [
            "This charm lets you cast {@spell Darkvision|XPHB}, and then it vanishes.",
        ],
        seeAlsoFacilities: ["lighthouse|au", "observatory|xdmg"],
    )

    ScrollView {
        VStack(alignment: .leading) {
            RewardStats(reward: reward)
            RewardEntries(reward: reward)
        }
        .tint(.statBlock)
        .padding()
    }
}
