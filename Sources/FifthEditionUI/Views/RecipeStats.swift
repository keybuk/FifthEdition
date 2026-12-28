//
//  RecipeStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

/// View displaying a recipe's stats.
///
/// A ``RecipeStats`` view displays the name of a recipe, followed by the time that it takes, how much it makes, and how
/// many people it serves. The two editions differ only in fonts and spacing, so there is one view for both.
///
/// ## Styling
/// The recipe's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be used to
/// apply the standard coloring to these elements while still using the primary UI color for the values for higher
/// contrast on a display:
/// ```swift
/// RecipeStats(recipe: recipe)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct RecipeStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Recipe to display.
    private let recipe: Recipe

    /// Edition whose format to display the recipe in.
    private let edition: Edition

    /// Creates a view of a recipe's stats.
    ///
    /// - Parameters:
    ///   - recipe: Recipe to display.
    ///   - edition: Edition whose format to display the recipe in, or `nil` for the edition inferred from the recipe.
    public init(recipe: Recipe, edition: Edition? = nil) {
        self.recipe = recipe
        self.edition = edition ?? recipe.edition
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: edition == .legacy ? 4 : nil) {
            Text("\(recipe.name)", bundle: .module)
                .contentHeading(edition: edition)

            ForEach(recipe.sortedTimeTypes, id: \.self) { type in
                if let minutes = recipe.time[type] {
                    Stat(
                        "\(type, style: markupStyle, locale: locale) Time:",
                        "\(minutes, format: .recipeTime, style: markupStyle, locale: locale)",
                    )
                }
            }

            if let makes = recipe.makes {
                if recipe.scale != 1 {
                    let scale = recipe.scale.formatted(.number.precision(.fractionLength(0...2)).locale(locale))
                    Stat("Makes", "\(scale) × \(entry: makes, style: markupStyle, locale: locale)")
                } else {
                    Stat("Makes", "\(entry: makes, style: markupStyle, locale: locale)")
                }
            }

            if let servings = recipe.serves {
                Stat("Serves", "\(servings, style: markupStyle, locale: locale)")
            }
        }
        .idealHeight()
    }
}

#Preview("Inferred (Modern)") {
    let recipe = Recipe(
        name: "Owlbear Milk",
        source: "HF",
        serves: .init(4...6),
        time: [.preparation: 10...10, .cooking: 90...90],
        ingredients: [],
        instructions: [],
    )

    ScrollView {
        RecipeStats(recipe: recipe)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let recipe = Recipe(
        name: "Owlbear Milk",
        source: "HF",
        reprintedAs: ["Owlbear Milk|HB"],
        serves: .init(4...6),
        time: [.preparation: 10...10, .cooking: 90...90],
        ingredients: [],
        instructions: [],
    )

    ScrollView {
        RecipeStats(recipe: recipe)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let recipe = Recipe(
        name: "Owlbear Milk",
        source: "HF",
        reprintedAs: ["Owlbear Milk|HB"],
        serves: .init(4...6),
        time: [.preparation: 10...10, .cooking: 90...90],
        ingredients: [],
        instructions: [],
    )

    ScrollView {
        RecipeStats(recipe: recipe, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let recipe = Recipe(
        name: "Owlbear Milk",
        source: "HF",
        serves: .init(4...6),
        time: [.preparation: 10...10, .cooking: 90...90],
        ingredients: [],
        instructions: [],
    )

    ScrollView {
        RecipeStats(recipe: recipe, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Makes") {
    let recipe = Recipe(
        name: "Owlbear Cookies",
        source: "HF",
        makes: "24 cookies",
        serves: .init(4...4, note: "as a snack"),
        ingredients: [],
        instructions: [],
    )

    ScrollView {
        RecipeStats(recipe: recipe)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Scaled") {
    let recipe = Recipe(
        name: "Owlbear Cookies",
        source: "HF",
        makes: "24 cookies",
        serves: .init(4...4, note: "as a snack"),
        ingredients: [],
        instructions: [],
    ).scaled(by: 2)

    ScrollView {
        RecipeStats(recipe: recipe)
            .tint(.statBlock)
            .padding()
    }
}
