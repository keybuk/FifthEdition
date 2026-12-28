//
//  LanguageTag+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension LanguageTag: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(LanguageTag, String)] = [
        (.any, "X"),
        (.all, "XX"),
        (.cantSpeakKnownLanguages, "CS"),
        (.languagesKnownInLife, "LF"),
        (.telepathy, "TP"),
        (.other, "OTH"),
        (.abyssal, "AB"),
        (.aquan, "AQ"),
        (.auran, "AU"),
        (.common, "C"),
        (.celestial, "CE"),
        (.commonSignLanguage, "CSL"),
        (.dwarvish, "D"),
        (.draconic, "DR"),
        (.deepSpeech, "DS"),
        (.druidic, "DU"),
        (.elvish, "E"),
        (.gnomish, "G"),
        (.giant, "GI"),
        (.goblin, "GO"),
        (.gith, "GTH"),
        (.halfling, "H"),
        (.infernal, "I"),
        (.ignan, "IG"),
        (.orc, "O"),
        (.primordial, "P"),
        (.sylvan, "S"),
        (.terran, "T"),
        (.thievesCant, "TC"),
        (.undercommon, "U"),
    ]
}
