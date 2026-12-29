//
//  Entry+RefFeat+PrintedEntryTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryRefFeatPrintedEntryTests {
    static let locale = Locale(identifier: "en_US")

    static let feat = Feat(name: "Archery", source: "XPHB", entries: ["You gain a +2 bonus."])

    @Test
    func `printedEntry(for:) is feat`() {
        #expect(
            Entry.RefFeat("Archery|XPHB").printedEntry(for: Self.feat, locale: Self.locale)
                == .entries(.init(name: "Archery", entries: ["You gain a +2 bonus."])),
        )
    }

    @Test
    func `printedEntry(for:) has name of reference`() {
        #expect(
            Entry.RefFeat("Archery|XPHB", name: "Bows").printedEntry(for: Self.feat, locale: Self.locale)
                == .entries(.init(name: "Bows", entries: ["You gain a +2 bonus."])),
        )
    }
}
