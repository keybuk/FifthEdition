//
//  Recipe+Scaling.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

public extension Recipe {
    /// Returns the recipe scaled to make more, or less.
    ///
    /// The amounts of the ingredients and equipment are multiplied, as is the number of people that the recipe serves,
    /// and units are made singular or plural to agree. The text of ``makes`` can't be multiplied, so ``scale`` says
    /// how many times to make it. Times and instructions stay as they are, so watch the oven.
    ///
    /// ```swift
    /// let feast = recipe.scaled(by: 2)
    /// feast.scale
    /// // 2.0
    /// ```
    ///
    /// Each amount that has changed is formatted with a tooltip that gives the amount in the original recipe. A recipe
    /// that has been scaled can be scaled again.
    ///
    /// - Parameter factor: Number to multiply the amounts by, which is more than zero.
    /// - Returns: Scaled recipe.
    func scaled(by factor: Double) -> Self {
        var recipe = self
        recipe.scale *= factor
        recipe.ingredients = ingredients.map { $0.scaled(by: factor) }
        recipe.equipment = equipment.map { $0.scaled(by: factor) }
        if let count = serves?.count {
            recipe.serves?.count = (count.lowerBound * factor)...(count.upperBound * factor)
        }
        return recipe
    }
}
