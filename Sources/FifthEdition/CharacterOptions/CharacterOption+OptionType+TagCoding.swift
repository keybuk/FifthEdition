//
//  CharacterOption+OptionType+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension CharacterOption.OptionType: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(CharacterOption.OptionType, String)] = [
        (.characterSecret, "CS"),
        (.darkGift, "DG"),
        (.optionalFeature, "OF"),
        (.path, "PTH"),
        (.replacementFeature, "RF:B"),
        (.supernaturalGift, "SG"),
    ]
}
