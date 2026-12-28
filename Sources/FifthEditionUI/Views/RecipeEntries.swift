//
//  RecipeEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

/// View displaying a recipe's ingredients and instructions.
///
/// A ``RecipeEntries`` view displays the ingredients of a recipe, its equipment and the cook's notes when it has them,
/// and its instructions, each beneath a heading.
///
/// Together with ``RecipeStats`` it makes a complete recipe:
/// ```swift
/// VStack(alignment: .leading) {
///     RecipeStats(recipe: recipe)
///     RecipeEntries(recipe: recipe)
/// }
/// .tint(.statBlock)
/// ```
///
/// To display a recipe that makes more or less, pass one that has been scaled:
/// ```swift
/// RecipeEntries(recipe: recipe.scaled(by: 2))
/// ```
///
/// Both editions display a recipe's ingredients and instructions in the same format, so the edition is accepted for
/// consistency with ``RecipeStats`` and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct RecipeEntries: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Recipe to display.
    private let recipe: Recipe

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a recipe's ingredients and instructions.
    ///
    /// - Parameters:
    ///   - recipe: Recipe to display.
    ///   - edition: Edition whose format to display the recipe in, or `nil` for the edition inferred from the recipe;
    ///     ignored, since both editions use the same format.
    public init(recipe: Recipe, edition: Edition? = nil) {
        self.recipe = recipe
        self.edition = edition
    }

    public var body: some View {
        VStack(alignment: .leading) {
            Group {
                if !recipe.ingredients.isEmpty {
                    VehicleSection("Ingredients") {
                        ingredients(recipe.ingredients)
                    }
                }

                if !recipe.equipment.isEmpty {
                    VehicleSection("Equipment") {
                        ingredients(recipe.equipment)
                    }
                }
            }
            .entryDepth(.subtitle)

            Group {
                if !recipe.cooksNotes.isEmpty {
                    VehicleSection("Cook's Notes") {
                        EntryView(recipe.cooksNotes)
                            .italic()
                    }
                }

                CreatureSection("Instructions", entries: recipe.instructions)
            }
            .entryDepth(.inline)
        }
        .idealHeight()
    }

    /// Returns a view of ingredients, with those of a group indented beneath its name.
    ///
    /// Others can follow a group, and only the indentation shows that they aren't in it.
    ///
    /// - Parameter entries: Ingredients to display.
    private func ingredients(_ entries: [Entry]) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            ForEach(entries.indices, id: \.self) { index in
                if case let .entries(group) = entries[index], let name = group.name {
                    Text(markup: name, style: markupStyle, locale: locale)
                        .font(.title3)
                        .foregroundStyle(.tint)

                    EntryView(group.entries)
                        .padding(.leading)
                } else {
                    EntryView(entries[index])
                }
            }
        }
    }
}

#Preview {
    let recipe = Recipe(
        name: "Owlbear Cookies",
        source: "HF",
        makes: "24 cookies",
        ingredients: [
            .ingredient(.init(entry: "{=amount1/v} cups flour", amounts: [1: 1.5])),
            .ingredient(.init(entry: "{=amount1/c} large {@unit {=amount1/v}|egg|eggs}", amounts: [1: 1])),
            .entries(.init(name: "Glaze", entries: [
                .ingredient(.init(entry: "{=amount1/v} cup sugar", amounts: [1: 0.33])),
            ])),
            "Salt, to taste",
        ],
        equipment: [
            .ingredient(.init(entry: "{=amount1/xt} baking sheet", amounts: [1: 1])),
        ],
        cooksNotes: ["Use the egg of a chicken. The owlbear will notice."],
        instructions: [
            "Mix everything but the sugar, and bake until golden.",
            .entries(.init(name: "To Make the Glaze", entries: ["Melt the sugar with a tablespoon of water."])),
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            RecipeStats(recipe: recipe)
            RecipeEntries(recipe: recipe)
        }
        .tint(.statBlock)
        .padding()
    }
}

#Preview("Scaled") {
    let recipe = Recipe(
        name: "Owlbear Cookies",
        source: "HF",
        makes: "24 cookies",
        ingredients: [
            .ingredient(.init(entry: "{=amount1/v} cups flour", amounts: [1: 1.5])),
            .ingredient(.init(entry: "{=amount1/c} large {@unit {=amount1/v}|egg|eggs}", amounts: [1: 1])),
            .entries(.init(name: "Glaze", entries: [
                .ingredient(.init(entry: "{=amount1/v} cup sugar", amounts: [1: 0.33])),
            ])),
            "Salt, to taste",
        ],
        equipment: [
            .ingredient(.init(entry: "{=amount1/xt} baking sheet", amounts: [1: 1])),
        ],
        cooksNotes: ["Use the egg of a chicken. The owlbear will notice."],
        instructions: [
            "Mix everything but the sugar, and bake until golden.",
            .entries(.init(name: "To Make the Glaze", entries: ["Melt the sugar with a tablespoon of water."])),
        ],
    ).scaled(by: 2)

    ScrollView {
        VStack(alignment: .leading) {
            RecipeStats(recipe: recipe)
            RecipeEntries(recipe: recipe)
        }
        .tint(.statBlock)
        .padding()
    }
}
