//
//  Resource.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/14/26.
//

import RawRepresentableOptions

/// Environments the creature may be found in.
@RawRepresentableOptions
public struct Habitat: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Anywhere.
    public static var any: Self

    /// Beneath the water.
    public static var underwater: Self

    /// Along the coast.
    public static var coastal: Self

    /// In the mountains.
    public static var mountain: Self

    /// On the grasslands.
    public static var grassland: Self

    /// In the hills.
    public static var hill: Self

    /// In arctic regions.
    public static var arctic: Self

    /// In towns and cities.
    public static var urban: Self

    /// In the forests.
    public static var forest: Self

    /// In the swamps.
    public static var swamp: Self

    /// The Underdark.
    public static var underdark: Self

    /// In the deserts.
    public static var desert: Self

    /// In the badlands.
    public static var badlands: Self

    /// On farmland.
    public static var farmland: Self

    /// On other planes of existence.
    public static var planar: Self

    /// In the Transitive Planes.
    @Option("planar, transitive") public static var planarTransitive: Self

    /// In the Elemental Planes.
    @Option("planar, elemental") public static var planarElemental: Self

    /// In the Inner Planes.
    @Option("planar, inner") public static var planarInner: Self

    /// In the Upper Planes.
    @Option("planar, upper") public static var planarUpper: Self

    /// In the Lower Planes.
    @Option("planar, lower") public static var planarLower: Self

    /// In the Feywild.
    @Option("planar, feywild") public static var planarFeywild: Self

    /// In the Shadowfell.
    @Option("planar, shadowfell") public static var planarShadowfell: Self

    /// On the Elemental Plane of Water.
    @Option("planar, water") public static var planarWater: Self

    /// On the Elemental Plane of Earth.
    @Option("planar, earth") public static var planarEarth: Self

    /// On the Elemental Plane of Fire.
    @Option("planar, fire") public static var planarFire: Self

    /// On the Elemental Plane of Air.
    @Option("planar, air") public static var planarAir: Self

    /// On the Plane of Ooze.
    @Option("planar, ooze") public static var planarOoze: Self

    /// On the Plane of Magma.
    @Option("planar, magma") public static var planarMagma: Self

    /// On the Plane of Ash.
    @Option("planar, ash") public static var planarAsh: Self

    /// On the Plane of Ice.
    @Option("planar, ice") public static var planarIce: Self

    /// In the Elemental Chaos.
    @Option("planar, elemental chaos") public static var planarElementalChaos: Self

    /// On the Ethereal Plane.
    @Option("planar, ethereal") public static var planarEthereal: Self

    /// On the Astral Plane.
    @Option("planar, astral") public static var planarAstral: Self

    /// In Arborea.
    @Option("planar, arborea") public static var planarArborea: Self

    /// In Arcadia.
    @Option("planar, arcadia") public static var planarArcadia: Self

    /// In the Beastlands.
    @Option("planar, beastlands") public static var planarBeastlands: Self

    /// In Bytopia.
    @Option("planar, bytopia") public static var planarBytopia: Self

    /// In Elysium.
    @Option("planar, elysium") public static var planarElysium: Self

    /// On Mount Celestia.
    @Option("planar, mount celestia") public static var planarMountCelestia: Self

    /// In Ysgard.
    @Option("planar, ysgard") public static var planarYsgard: Self

    /// In the Abyss.
    @Option("planar, abyss") public static var planarAbyss: Self

    /// In Acheron.
    @Option("planar, acheron") public static var planarAcheron: Self

    /// In Carceri.
    @Option("planar, carceri") public static var planarCarceri: Self

    /// In Gehenna.
    @Option("planar, gehenna") public static var planarGehenna: Self

    /// In Hades.
    @Option("planar, hades") public static var planarHades: Self

    /// In the Nine Hells.
    @Option("planar, nine hells") public static var planarNineHells: Self

    /// In Pandemonium.
    @Option("planar, pandemonium") public static var planarPandemonium: Self

    /// In Limbo.
    @Option("planar, limbo") public static var planarLimbo: Self

    /// In Mechanus.
    @Option("planar, mechanus") public static var planarMechanus: Self

    /// In the Outlands.
    @Option("planar, outlands") public static var planarOutlands: Self

    /// In the Emerald Dream.
    @Option("planar, emerald dream") public static var planarEmeraldDream: Self

    /// In the Twisting Nether.
    @Option("planar, twisting nether") public static var planarTwistingNether: Self
}

/// Expendable resource.
///
/// Usually provided as a ``Dice`` formula given in the associated value of ``resource(_:value:)``. The `value`
/// associated value is `nil` if the initial value matches the ``Dice/average``, otherwise provides the initial
/// value.
///
/// In the event the formula is not parseable, the value and formula are given in the associated values of
/// ``value(_:formula:)``.
///
/// For convenience, ``init(integerLiteral:)`` and ``init(stringLiteral:)`` permit ``Resource`` values to be
/// specified as integer and string literals.
public enum Resource: Equatable, Hashable, Sendable {
    /// Resource given as a dice formula; `value` is the initial value when it differs from the average of the formula.
    case resource(Dice, value: Int? = nil)

    /// Resource given as a fixed value; `formula` is the text of a formula that could not be parsed.
    case value(Int, formula: String? = nil)
}

extension Resource: ExpressibleByIntegerLiteral, ExpressibleByStringLiteral {
    /// Initialize from an integer literal.
    ///
    /// Sets ``value(_:formula:)``.
    public init(integerLiteral value: IntegerLiteralType) {
        self = .value(value)
    }

    /// Initialize from a string literal.
    ///
    /// Sets ``resource(_:value:)`` to `value` parsed as a ``Dice`` formula.
    public init(stringLiteral value: StringLiteralType) {
        guard let dice = Dice(string: value) else {
            fatalError("String literal must be a dice notation")
        }
        self = .resource(dice)
    }
}

extension Resource: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case let (.resource(lhsFormula, lhsValue), .resource(rhsFormula, rhsValue)):
            if (lhsValue ?? lhsFormula.average) != (rhsValue ?? rhsFormula.average) {
                (lhsValue ?? lhsFormula.average) < (rhsValue ?? rhsFormula.average)
            } else if lhsFormula != rhsFormula {
                lhsFormula < rhsFormula
            } else {
                lhsValue == nil && rhsValue != nil
            }
        case let (.value(lhsValue, lhsFormula), .value(rhsValue, rhsFormula)):
            if lhsValue != rhsValue {
                lhsValue < rhsValue
            } else {
                switch (lhsFormula, rhsFormula) {
                case let (lhsFormula?, rhsFormula?): lhsFormula < rhsFormula
                case (nil, _?): true
                default: false
                }
            }
        case let (.resource(lhsFormula, lhsValue), .value(rhsValue, _)):
            if (lhsValue ?? lhsFormula.average) != rhsValue {
                (lhsValue ?? lhsFormula.average) < rhsValue
            } else {
                true
            }
        case let (.value(lhsValue, _), .resource(rhsFormula, rhsValue)):
            lhsValue < (rhsValue ?? rhsFormula.average)
        }
    }
}

/// Treasure awarded for defeating the creature.
@RawRepresentableOptions
public struct Treasure: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Any treasure.
    public static var any: Self

    /// Treasure carried by an individual creature.
    public static var individual: Self

    /// Magic items of the Arcana theme.
    public static var arcana: Self

    /// Magic items of the Armaments theme.
    public static var armaments: Self

    /// Magic items of the Implements theme.
    public static var implements: Self

    /// Magic items of the Relics theme.
    public static var relics: Self
}
