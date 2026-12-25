//
//  Ability.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/26/26.
//

/// The six abilities.
///
/// All creatures have six abilities that measure physical and mental characteristics.
public enum Ability: String, CaseIterable, Codable, Sendable {
    /// Physical might.
    case strength

    /// Agility, reflexes, and balance.
    case dexterity

    /// Health and stamina.
    case constitution

    /// Reasoning and memory.
    case intelligence

    /// Perceptiveness and mental fortitude.
    case wisdom

    /// Confidence, poise, and charm.
    case charisma
}

extension Ability: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}

public extension Ability {
    /// Ability grouping.
    ///
    /// The six abilities are divided into two groups of three, representing the ``physical`` and ``mental`` abilities.
    enum Group: CaseIterable, Equatable, Hashable, Sendable {
        /// Strength, Dexterity, and Constitution.
        case physical

        /// Intelligence, Wisdom, and Charisma.
        case mental
    }

    /// Returns whether this ability is physical or mental.
    var group: Group {
        switch self {
        case .constitution, .dexterity, .strength:
            .physical
        case .charisma, .intelligence, .wisdom:
            .mental
        }
    }
}

/// Ability modifier.
///
/// Each ``Ability`` has a modifier applied when making D20 Tests, typically in the range `-5...10` given in the
/// associated value of ``modifier(_:)``.
///
/// Special rules are given as human-readable text in the associated value of ``special(_:)``.
///
/// For convenience, ``init(integerLiteral:)`` and ``init(stringLiteral:)`` permit ``AbilityModifier`` values to be
/// specified as integer and string literals.
public enum AbilityModifier: Equatable, Hashable, Sendable {
    /// Modifier added to the roll.
    case modifier(Int)

    /// Special rules, given as human-readable text.
    case special(String)
}

public extension AbilityModifier {
    /// Initialize from an ability score.
    /// - Parameter abilityScore: Ability score to derive modifier from.
    /// - Returns: Ability modifier, or `nil` if `abilityScore` is ``AbilityScore/special(_:)``.
    init?(_ abilityScore: AbilityScore) {
        guard case let .score(score) = abilityScore else { return nil }
        self = .modifier(Int((Double(score - 10) / 2).rounded(.down)))
    }
}

extension AbilityModifier: ExpressibleByIntegerLiteral, ExpressibleByStringLiteral {
    /// Initialize ``modifier(_:)`` from an integer literal.
    public init(integerLiteral value: Int) {
        self = .modifier(value)
    }

    /// Initialize ``special(_:)`` from a string literal.
    public init(stringLiteral value: String) {
        self = .special(value)
    }
}

extension AbilityModifier: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case let (.modifier(lhsModifier), .modifier(rhsModifier)):
            lhsModifier < rhsModifier
        case let (.special(lhsSpecial), .special(rhsSpecial)):
            lhsSpecial < rhsSpecial
        case (_, .special): true
        default: false
        }
    }
}

extension AbilityModifier: CustomStringConvertible {
    public var description: String {
        switch self {
        case let .modifier(modifier):
            modifier.formatted(.number.sign(strategy: .always()))
        case let .special(special):
            special
        }
    }
}

/// Ability score.
///
/// Each ``Ability`` has a score from `1...30` given in the associated value of ``score(_:)``.
///
/// Special rules are given as human-readable text in the associated value of ``special(_:)``.
///
/// For convenience, ``init(integerLiteral:)`` and ``init(stringLiteral:)`` permit ``AbilityScore`` values to be
/// specified as integer and string literals.
///
/// The text of ``special(_:)`` may contain inline markup, see <doc:Markup>.
public enum AbilityScore: Equatable, Hashable, Sendable {
    /// Score of the ability.
    case score(Int)

    /// Special rules, given as human-readable text.
    case special(String)
}

extension AbilityScore: ExpressibleByIntegerLiteral, ExpressibleByStringLiteral {
    /// Initialize ``score(_:)`` from an integer literal.
    public init(integerLiteral value: Int) {
        self = .score(value)
    }

    /// Initialize ``special(_:)`` from a string literal.
    public init(stringLiteral value: String) {
        self = .special(value)
    }
}

extension AbilityScore: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case let (.score(lhsScore), .score(rhsScore)):
            lhsScore < rhsScore
        case let (.special(lhsSpecial), .special(rhsSpecial)):
            lhsSpecial < rhsSpecial
        case (_, .special): true
        default: false
        }
    }
}

extension AbilityScore: CustomStringConvertible {
    public var description: String {
        switch self {
        case let .score(score): score.formatted(.number)
        case let .special(special): special
        }
    }
}

public extension AbilityScore {
    /// Whether the score is special rules, rather than a number.
    var isSpecial: Bool {
        if case .special = self { true } else { false }
    }
}

/// Whether a roll is made with advantage or disadvantage.
///
/// ``advantage`` reflects the positive circumstances surrounding a d20 roll, while ``disadvantage`` reflects negative
/// circumstances.
public enum Advantage: CaseIterable, Sendable {
    /// Roll two d20s and use the higher roll.
    case advantage

    /// Roll two d20s and use the lower roll.
    case disadvantage
}

/// How an initiative roll is made.
///
/// Initiative determines the order of turns during combat.
///
/// ``modifier(_:)`` indicates the creature uses a different modifier to its dexterity, ``proficiency(_:)``
/// indicates the creature adds their proficiency bonus to the roll once or twice, and ``advantage(_:)`` indicates the
/// roll is made with advantage.
///
/// For convenience, ``init(integerLiteral:)`` permits ``Initiative/modifier(_:)`` values to be specified as integer
/// literals.
public enum Initiative: Equatable, Hashable, Sendable {
    /// Roll uses the given modifier in place of the creature's Dexterity modifier.
    case modifier(Int)

    /// Roll adds the creature's Proficiency Bonus once or twice.
    case proficiency(Proficiency)

    /// Roll is made with Advantage or Disadvantage.
    case advantage(Advantage)
}

extension Initiative: ExpressibleByIntegerLiteral {
    /// Initialize ``modifier(_:)`` from an integer literal.
    public init(integerLiteral value: Int) {
        self = .modifier(value)
    }
}

/// Passive ability score.
///
/// A passive check is a special kind of ``Ability`` check that doesn't involve any die rolls, typically in the range
/// `-5...20` and given in ``passive(_:)``.
///
/// Special rules are given as human-readable text in the associated value of ``special(_:)``.
///
/// For convenience, ``init(integerLiteral:)`` and ``init(stringLiteral:)`` permit ``Passive`` values to be
/// specified as integer and string literals.
public enum Passive: Equatable, Hashable, Sendable {
    /// Passive score.
    case passive(Int)

    /// Special rules, given as human-readable text.
    case special(String)
}

public extension Passive {
    /// Initialize from an ability modifier.
    /// - Parameters:
    ///   - abilityModifier: Ability modifier to derive passive score from.
    ///   - advantage: Whether the check has advantage or disadvantage.
    /// - Returns: Passive score, or `nil` if `abilityModifier` is ``AbilityModifier/special(_:)``.
    init?(_ abilityModifier: AbilityModifier?, advantage: Advantage? = nil) {
        guard case let .modifier(modifier) = abilityModifier else { return nil }
        let advantageModifier = switch advantage {
        case .advantage: 5
        case .disadvantage: -5
        default: 0
        }
        self = .passive(10 + modifier + advantageModifier)
    }
}

extension Passive: ExpressibleByIntegerLiteral, ExpressibleByStringLiteral {
    /// Initialize ``passive(_:)`` from an integer literal.
    public init(integerLiteral value: Int) {
        self = .passive(value)
    }

    /// Initialize ``special(_:)`` from a string literal.
    public init(stringLiteral value: String) {
        self = .special(value)
    }
}

extension Passive: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case let (.passive(lhsPassive), .passive(rhsPassive)):
            lhsPassive < rhsPassive
        case let (.special(lhsSpecial), .special(rhsSpecial)):
            lhsSpecial < rhsSpecial
        case (_, .special): true
        default: false
        }
    }
}

extension Passive: CustomStringConvertible {
    public var description: String {
        switch self {
        case let .passive(passive): passive.formatted(.number)
        case let .special(special): special
        }
    }
}

/// Whether a roll is made with proficiency or expertise.
///
/// `rawValue` is the number of times a creature's proficiency bonus should be added to the roll.
public enum Proficiency: Int, CaseIterable, Codable, Sendable {
    /// Proficiency Bonus is added once.
    case proficient = 1

    /// Proficiency Bonus is added twice.
    case expertise = 2
}

/// The eighteen skills.
///
/// Most ``Ability`` checks involve using a skill, which represents a category of things creatures try to do with an
/// ability check.
public enum Skill: String, CaseIterable, Codable, CodingKeyRepresentable, Sendable {
    /// Stay on your feet in a tricky situation, or perform an acrobatic stunt; uses Dexterity.
    case acrobatics

    /// Calm or train an animal, or get an animal to behave in a certain way; uses Wisdom.
    case animalHandling = "animal handling"

    /// Recall lore about spells, magic items, and the planes of existence; uses Intelligence.
    case arcana

    /// Jump farther than normal, stay afloat in rough water, or break something; uses Strength.
    case athletics

    /// Tell a convincing lie, or wear a disguise convincingly; uses Charisma.
    case deception

    /// Recall lore about historical events, people, nations, and cultures; uses Intelligence.
    case history

    /// Discern a person's mood and intentions; uses Wisdom.
    case insight

    /// Awe or threaten someone into doing what you want; uses Charisma.
    case intimidation

    /// Find obscure information in books, or deduce how something works; uses Intelligence.
    case investigation

    /// Diagnose an illness, or determine what killed the recently slain; uses Wisdom.
    case medicine

    /// Recall lore about terrain, plants, animals, and weather; uses Intelligence.
    case nature

    /// Using a combination of senses, notice something that's easy to miss; uses Wisdom.
    case perception

    /// Act, tell a story, perform music, or dance; uses Charisma.
    case performance

    /// Honestly and graciously convince someone of something; uses Charisma.
    case persuasion

    /// Recall lore about gods, religious rituals, and holy symbols; uses Intelligence.
    case religion

    /// Pick a pocket, conceal a handheld object, or perform legerdemain; uses Dexterity.
    case sleightOfHand = "sleight of hand"

    /// Escape notice by moving quietly and hiding behind things; uses Dexterity.
    case stealth

    /// Follow tracks, forage, find a trail, or avoid natural hazards; uses Wisdom.
    case survival
}

public extension Skill {
    /// Returns the ability the skill most often applies to.
    var ability: Ability {
        switch self {
        case .acrobatics: .dexterity
        case .animalHandling: .wisdom
        case .arcana: .intelligence
        case .athletics: .strength
        case .deception: .charisma
        case .history: .intelligence
        case .insight: .wisdom
        case .intimidation: .charisma
        case .investigation: .intelligence
        case .medicine: .wisdom
        case .nature: .intelligence
        case .perception: .wisdom
        case .performance: .charisma
        case .persuasion: .charisma
        case .religion: .intelligence
        case .sleightOfHand: .dexterity
        case .stealth: .dexterity
        case .survival: .wisdom
        }
    }
}
