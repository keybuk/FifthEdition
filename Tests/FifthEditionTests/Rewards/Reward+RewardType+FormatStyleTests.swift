//
//  Reward+RewardType+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct RewardTypeFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [(Reward.RewardType, String)] = [
        (.blessing, "Blessing"),
        (.boon, "Boon"),
        (.charm, "Charm"),
        (.curse, "Curse"),
        (.draconicGift, "Draconic Gift"),
        (.fragmentOfSuffering, "Fragment of Suffering"),
        (.inhabitation, "Inhabitation"),
        (.other, "Other"),
        (.pietyTrait, "Piety Trait"),
        (.init(rawValue: "SpideySense"), "SpideySense"),
    ]

    @Test(arguments: expectedValues)
    func `rewardType formats type`(type: Reward.RewardType, expected: String) {
        let formatter: Reward.RewardType.FormatStyle = .rewardType.locale(Self.locale)
        let formatted = formatter.format(type)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(type)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.rewardType == type)
    }

    @Test
    func `Every option has an expected value`() {
        #expect(Set(Reward.RewardType.allCases).isSubset(of: Self.expectedValues.map(\.0)))
    }
}
