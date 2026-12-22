//
//  String+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct StringChangeableTests {
    @Test
    func `addToDC(_:) adds to the DC of each dc tag`() throws {
        let text = "{@dc 13} Constitution, or {@dc 15|DC 15} Wisdom"
        #expect(try text.applying(.addToDC(2)) == "{@dc 15} Constitution, or {@dc 17} Wisdom")
    }

    @Test
    func `addToHit(_:) adds to the bonus of each hit tag`() throws {
        let text = "{@hit 4} to hit, or {@hit +1} with a club"
        #expect(try text.applying(.addToHit(-2)) == "{@hit 2} to hit, or {@hit -1} with a club")
    }

    @Test
    func `replace(_:in:) replaces each match`() throws {
        let text = "The wolf bites another wolf."
        let change = TextChange.replace(Replacement("wolf", replacement: "dog"))
        #expect(try text.applying(change) == "The dog bites another dog.")
    }

    @Test
    func `replace(_:in:) does nothing when the change doesn't reach text`() throws {
        let change = TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])
        #expect(try "The wolf".applying(change) == "The wolf")
    }

    @Test
    func `replace(_:in:) leaves tags whole`() throws {
        let text = "The {@creature wolf} bites the wolf with {@b {@i wolf} teeth}."
        let change = TextChange.replace(Replacement("wolf", replacement: "dog"))
        #expect(try text.applying(change) == "The {@creature wolf} bites the dog with {@b {@i wolf} teeth}.")
    }

    @Test
    func `replace(_:in:) changes tags when tag insensitive`() throws {
        let text = "The {@creature wolf} bites the wolf."
        let change = TextChange.replace(Replacement("wolf", replacement: "dog", isTagInsensitive: true))
        #expect(try text.applying(change) == "The {@creature dog} bites the dog.")
    }

    @Test
    func `replace(_:in:) changes text after an unmatched brace`() throws {
        let change = TextChange.replace(Replacement("wolf", replacement: "dog"))
        #expect(try "{wolf} wolf".applying(change) == "{dog} dog")
    }

    @Test
    func `replace(_:in:) expands groups as in JavaScript`() throws {
        let replacement = Replacement("(the|a) (wolf)", replacement: "$1 big $2, $$5 ($&) $3 $")
        #expect(try "the wolf".applying(.replace(replacement)) == "the big wolf, $5 (the wolf) $3 $")
    }
}

struct StringReplaceVariablesTests {
    static let variables = CopyVariables(name: "Wolf", shortName: "the wolf", proficiencyBonus: 2)

    @Test
    func `replaceVariables(_:) fills each variable`() throws {
        let text = "<$title_short_name$> bites ({@hit <$to_hit__str$>})."
        #expect(try text.applying(.replaceVariables(Self.variables)) == "The wolf bites ({@hit +2}).")
    }

    @Test
    func `replaceVariables(_:) leaves an unknown variable as written`() throws {
        #expect(try "<$spideysense$>".applying(.replaceVariables(Self.variables)) == "<$spideysense$>")
    }

    @Test
    func `replaceVariables(_:) throws on an invalid variable`() {
        #expect(throws: CopyError.invalidVariable("dc__luck")) {
            try "DC <$dc__luck$>".applying(.replaceVariables(Self.variables))
        }
    }
}
