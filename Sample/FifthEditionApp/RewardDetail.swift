//
//  RewardDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the type and description of a reward, with rolls that can be made.
struct RewardDetail: View {
    /// Reward to display.
    private let reward: Reward

    /// Creates a view of a reward.
    /// - Parameter reward: Reward to display.
    init(reward: Reward) {
        self.reward = reward
    }

    var body: some View {
        VStack(alignment: .leading) {
            RewardStats(reward: reward)
            RewardEntries(reward: reward)
        }
        .statBlockStyle(edition: reward.edition)
    }
}

#Preview {
    ScrollView {
        RewardDetail(reward: Reward(
            name: "Blessing of Health",
            source: "DMG",
            type: .blessing,
            entries: ["Your Constitution score increases by 2, up to a maximum of 22."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
