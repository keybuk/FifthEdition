//
//  RecipeDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the stats, ingredients and instructions of a recipe.
struct RecipeDetail: View {
    /// Recipe to display.
    private let recipe: Recipe

    /// Creates a view of a recipe.
    /// - Parameter recipe: Recipe to display.
    init(recipe: Recipe) {
        self.recipe = recipe
    }

    var body: some View {
        VStack(alignment: .leading) {
            RecipeStats(recipe: recipe)
            RecipeEntries(recipe: recipe)
        }
        .statBlockStyle(edition: recipe.edition)
    }
}

#Preview {
    ScrollView {
        RecipeDetail(recipe: Recipe(
            name: "Braised Lamb",
            source: "HF",
            serves: .init(4...6),
            ingredients: [.ingredient(.init(entry: "{=amount1/v} tablespoons olive oil", amounts: [1: 1.5]))],
            instructions: ["In a small nonstick skillet over medium heat, mix the olive oil, garlic, and thyme."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}
