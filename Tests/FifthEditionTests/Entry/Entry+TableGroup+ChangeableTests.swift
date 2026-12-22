//
//  Entry+TableGroup+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct EntryTableGroupChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applying(_:) changes the text of the entries, and not the name`() throws {
        let value = Entry.TableGroup(name: "wolf", tables: [.init(name: "wolf", rows: [.cells(["wolf"])])])
        #expect(try value.applying(Self.change) == Entry.TableGroup(
            name: "wolf",
            tables: [.init(name: "dog", rows: [.cells(["dog"])])],
        ))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let value = Entry.TableGroup(name: "wolf", tables: [.init(name: "wolf", rows: [.cells(["wolf"])])])
        #expect(try value.applying(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])) == Entry
            .TableGroup(
                name: "dog",
                tables: [.init(name: "wolf", rows: [.cells(["wolf"])])],
            ))
    }
}
