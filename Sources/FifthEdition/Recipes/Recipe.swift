//
//  Recipe.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit
import RawRepresentableOptions

/// Recipe for a dish or a drink, for adventurers who have been to the shops.
///
/// ## Parsing
/// The collection of recipes in the 5etools data is obtained by parsing ``Recipes`` and iterating the
/// ``Recipes/recipes`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Recipe: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the recipe.
    public var name: String

    /// Alternative names for the recipe.
    public var alias: Set<String> = []

    // MARK: Source

    /// Source identifier this recipe comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this recipe is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this recipe is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this recipe is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this recipe is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Other sources that the recipe comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that reference the recipe.
    public var referenceSources: Set<String> = []

    /// Where the recipe is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Recipe that this is a copy of.
    ///
    /// Set when the recipe is decoded as a ``Copy`` of its parent. It is encoded along with every property that was
    /// taken from the parent.
    public var copyOf: UID?

    // MARK: Stats

    /// Chapter of the source that the recipe is in, such as "Elven" or "The Yawning Portal".
    public var type: String?

    /// How much the recipe makes, such as "24 cookies".
    public var makes: Entry?

    /// How many people the recipe serves.
    public var serves: Servings?

    /// Minutes that the recipe takes, for each part of the work that it gives a time for.
    public var time: [TimeType: ClosedRange<Int>] = [:]

    /// How many times the original amounts the recipe has been scaled to, by ``scaled(by:)``.
    ///
    /// It isn't encoded, because the scaled amounts are.
    public var scale: Double = 1

    // MARK: Entry

    /// Ingredients, which may be in groups with a name.
    public var ingredients: [Entry]

    /// Equipment to use, beyond what every kitchen has.
    public var equipment: [Entry] = []

    /// Advice from the cook.
    public var cooksNotes: [Entry] = []

    /// Steps to follow.
    public var instructions: [Entry]

    // MARK: Tags

    /// Allergens that the ingredients contain.
    public var allergenGroups: Set<AllergenGroup> = []

    /// Who can eat the dish.
    public var diet: Diet?

    /// Kinds of dish that this is.
    public var dishTypes: Set<DishType> = []

    /// Miscellaneous tags.
    public var miscTags: Set<MiscTag> = []

    // MARK: Media

    /// Whether there is lore about the recipe.
    public var hasFluff: Bool = false

    /// Whether there are images of the recipe.
    public var hasFluffImages: Bool = false
}

extension Recipe: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .recipe
}

extension Recipe: EditionStoring {}

extension Recipe: FluffProviding {
    /// Kind of content that the fluff of a recipe is.
    public static let fluffEntity: Entity = .recipeFluff
}

public extension Recipe {
    /// Allergen that food must be labeled with.
    enum AllergenGroup: String, CaseIterable, Codable, Sendable {
        /// Celery, including celeriac.
        case celery

        /// Crab, lobster, shrimp, and the like.
        case crustaceans

        /// Eggs, of chickens or otherwise.
        case eggs

        /// Fish, including fish sauce.
        case fish

        /// Wheat, rye, barley, and other cereals that contain gluten.
        case gluten

        /// Lupin flour and seeds.
        case lupin

        /// Milk, and what is made from it.
        case milk

        /// Mussels, squid, snails, and the like.
        case molluscs

        /// Mustard, including its leaves and seeds.
        case mustard

        /// Nuts that grow on trees.
        case nuts

        /// Peanuts, which don't.
        case peanuts

        /// Sesame seeds and oil.
        case sesame

        /// Soya beans, and what is made from them.
        case soya

        /// Sulphites, as in wine and dried fruit.
        case sulphites
    }
}

public extension Recipe {
    /// Who can eat a dish.
    enum Diet: String, CaseIterable, Codable, Sendable {
        /// Dish contains meat or fish.
        case omnivorous

        /// Dish contains nothing from an animal.
        case vegan

        /// Dish contains no meat or fish.
        case vegetarian
    }
}

public extension Recipe {
    /// Kind of dish.
    @RawRepresentableOptions
    struct DishType: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Small dish before a meal.
        public static var appetizer: Self

        /// Loaf, bun, or biscuit.
        public static var bread: Self

        /// Mixed drink with alcohol.
        public static var cocktail: Self

        /// Sweet dish after a meal.
        public static var dessert: Self

        /// Drink without alcohol.
        public static var drink: Self

        /// Main dish of a meal.
        public static var entree: Self

        /// Drink for an occasion.
        public static var libation: Self

        /// Pie, tart, or other baked treat.
        public static var pastry: Self

        /// Salad.
        public static var salad: Self

        /// Dish served beside the main dish.
        public static var side: Self

        /// Something to eat between meals, or between fights.
        public static var snack: Self

        /// Soup or stew.
        public static var soup: Self

        /// Cookie, candy, or other sweet thing.
        public static var sweet: Self
    }
}

public extension Recipe {
    /// Miscellaneous tag of a recipe.
    enum MiscTag: String, CaseIterable, Codable, Sendable {
        /// Dish contains alcohol.
        case alcohol

        /// Dish is for a feast.
        case feast
    }
}

public extension Recipe {
    /// Part of the work that a recipe gives a time for.
    ///
    /// Homebrew may have parts of its own. The options are in the order that they are printed.
    @RawRepresentableOptions
    struct TimeType: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Everything, from the first chop to the last bite.
        public static var total: Self

        /// Getting the ingredients ready.
        public static var preparation: Self

        /// Cooking.
        public static var cooking: Self
    }
}

extension Recipe.TimeType: Comparable {
    /// Times are ordered as they are printed: the total, preparation, cooking, and then those from homebrew by name.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        let end = allCases.count
        return (allCases.firstIndex(of: lhs) ?? end, lhs.rawValue) < (allCases.firstIndex(of: rhs) ?? end, rhs.rawValue)
    }
}

public extension Recipe {
    /// Parts of the work that the recipe gives a time for, in the order that they are printed.
    ///
    /// ```swift
    /// Recipe(name: "Heroes' Feast", ..., time: [.cooking: 45...45, .preparation: 10...15], ...)
    ///     .sortedTimeTypes
    /// // [.preparation, .cooking]
    /// ```
    var sortedTimeTypes: [TimeType] {
        time.keys.sorted()
    }
}
