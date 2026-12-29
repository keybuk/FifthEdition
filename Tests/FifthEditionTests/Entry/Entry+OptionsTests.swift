//
//  Entry+OptionsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/3/26.
//

import Testing
@testable import FifthEdition

struct EntryOptionsTests {
    @Test
    func `sortedEntries orders options by name`() {
        let options = Entry.Options(entries: [
            .entries(.init(name: "Protection", entries: ["Third."])),
            .item(.init(name: "Defense", entry: "Second.")),
            .entries(.init(name: "Archery", entries: ["First."])),
        ])
        #expect(options.sortedEntries == [
            .entries(.init(name: "Archery", entries: ["First."])),
            .item(.init(name: "Defense", entry: "Second.")),
            .entries(.init(name: "Protection", entries: ["Third."])),
        ])
    }

    @Test
    func `sortedEntries orders options that refer to content by the name displayed`() {
        let options = Entry.Options(entries: [
            .refOptionalFeature(.init("Fighting Style: Archery|UA", name: "Defense")),
            .refSubclassFeature(.init("Frenzy|Barbarian||Berserker||3")),
            .refFeat(.init("Archery|XPHB")),
            .refClassFeature(.init("Rage|Barbarian||1")),
        ])
        #expect(options.sortedEntries == [
            .refFeat(.init("Archery|XPHB")),
            .refOptionalFeature(.init("Fighting Style: Archery|UA", name: "Defense")),
            .refSubclassFeature(.init("Frenzy|Barbarian||Berserker||3")),
            .refClassFeature(.init("Rage|Barbarian||1")),
        ])
    }

    @Test
    func `sortedEntries places options without a name last`() {
        let options = Entry.Options(entries: [
            "First without a name.",
            .entries(.init(name: "Protection", entries: ["Named."])),
            "Second without a name.",
        ])
        #expect(options.sortedEntries == [
            .entries(.init(name: "Protection", entries: ["Named."])),
            "First without a name.",
            "Second without a name.",
        ])
    }

    @Test
    func `sortedEntries keeps the order of options with the same name`() {
        let options = Entry.Options(entries: [
            .entries(.init(name: "Archery", entries: ["First."])),
            .entries(.init(name: "Archery", entries: ["Second."])),
        ])
        #expect(options.sortedEntries == options.entries)
    }
}
