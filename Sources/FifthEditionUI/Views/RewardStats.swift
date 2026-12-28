//
//  RewardStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

/// View displaying a reward's stats.
///
/// A ``RewardStats`` view displays the name of a reward, followed by its type and rarity, such as "Draconic Gift,
/// Rare". The two editions differ only in fonts, spacing, and the color of the type and rarity, so there is one view
/// for both.
///
/// ## Styling
/// The reward's name uses the active ``tint(_:)`` color. The `statBlock` color can be used to apply the standard
/// coloring:
/// ```swift
/// RewardStats(reward: reward)
///     .tint(.statBlock)
/// ```
///
/// The type and rarity are displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct RewardStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Reward to display.
    private let reward: Reward

    /// Edition whose format to display the reward in.
    private let edition: Edition

    /// Creates a view of a reward's stats.
    ///
    /// - Parameters:
    ///   - reward: Reward to display.
    ///   - edition: Edition whose format to display the reward in, or `nil` for the edition inferred from the reward.
    public init(reward: Reward, edition: Edition? = nil) {
        self.reward = reward
        self.edition = edition ?? reward.edition
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: edition == .legacy ? 4 : nil) {
            Text("\(reward.name)", bundle: .module)
                .contentHeading(edition: edition)

            typeAndRarity
                .foregroundStyle(edition == .legacy ? Color.primary : Color.secondary)
                .italic()
        }
        .idealHeight()
    }

    /// Type of the reward, followed by its rarity when that is printed.
    private var typeAndRarity: Text {
        if let rarity = reward.rarity, rarity.isPrinted {
            Text(
                "\(reward.type, style: markupStyle, locale: locale), \(rarity, style: markupStyle, locale: locale)",
                bundle: .module,
            )
        } else {
            Text("\(reward.type, style: markupStyle, locale: locale)", bundle: .module)
        }
    }
}

#Preview("Inferred (Modern)") {
    let reward = Reward(
        name: "Blessing of Health",
        source: "DMG",
        type: .blessing,
        entries: [],
    )

    ScrollView {
        RewardStats(reward: reward)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let reward = Reward(
        name: "Blessing of Health",
        source: "DMG",
        reprintedAs: ["Blessing of Health|XDMG"],
        type: .blessing,
        entries: [],
    )

    ScrollView {
        RewardStats(reward: reward)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let reward = Reward(
        name: "Blessing of Health",
        source: "DMG",
        reprintedAs: ["Blessing of Health|XDMG"],
        type: .blessing,
        entries: [],
    )

    ScrollView {
        RewardStats(reward: reward, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let reward = Reward(
        name: "Blessing of Health",
        source: "DMG",
        type: .blessing,
        entries: [],
    )

    ScrollView {
        RewardStats(reward: reward, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Rarity") {
    let reward = Reward(
        name: "Draconic Senses",
        source: "FTD",
        type: .draconicGift,
        rarity: .rare,
        entries: [],
    )

    ScrollView {
        RewardStats(reward: reward)
            .tint(.statBlock)
            .padding()
    }
}
