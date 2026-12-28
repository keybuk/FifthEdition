//
//  RecipeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct RecipeTests {
    @Test
    func `Time types are sorted in print order`() {
        let recipe = Recipe(
            name: "Owlbear Milk",
            source: "HF",
            time: [.init(rawValue: "fermentation"): 1440...1440, .cooking: 10...15, .preparation: 5...5],
            ingredients: [],
            instructions: [],
        )
        #expect(recipe.sortedTimeTypes == [.preparation, .cooking, .init(rawValue: "fermentation")])
    }
}

struct RecipeTimeTypeComparableTests {
    static let ordered: [Recipe.TimeType] = [
        .total,
        .preparation,
        .cooking,
        .init(rawValue: "chilling"),
        .init(rawValue: "fermentation"),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: Recipe.TimeType) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: Recipe.TimeType),
        rhs: (offset: Int, element: Recipe.TimeType),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: Recipe.TimeType) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }

    @Test
    func `Sorting gives the same order regardless of initial order`() {
        #expect(Self.ordered.reversed().sorted() == Self.ordered)
    }
}
