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
    private enum Options: String {
        /// Anywhere.
        case any

        /// Beneath the water.
        case underwater

        /// Along the coast.
        case coastal

        /// In the mountains.
        case mountain

        /// On the grasslands.
        case grassland

        /// In the hills.
        case hill

        /// In arctic regions.
        case arctic

        /// In towns and cities.
        case urban

        /// In the forests.
        case forest

        /// In the swamps.
        case swamp

        /// The Underdark.
        case underdark

        /// In the deserts.
        case desert

        /// In the badlands.
        case badlands

        /// On farmland.
        case farmland

        /// On other planes of existence.
        case planar

        /// In the Transitive Planes.
        case planarTransitive = "planar, transitive"

        /// In the Elemental Planes.
        case planarElemental = "planar, elemental"

        /// In the Inner Planes.
        case planarInner = "planar, inner"

        /// In the Upper Planes.
        case planarUpper = "planar, upper"

        /// In the Lower Planes.
        case planarLower = "planar, lower"

        /// In the Feywild.
        case planarFeywild = "planar, feywild"

        /// In the Shadowfell.
        case planarShadowfell = "planar, shadowfell"

        /// On the Elemental Plane of Water.
        case planarWater = "planar, water"

        /// On the Elemental Plane of Earth.
        case planarEarth = "planar, earth"

        /// On the Elemental Plane of Fire.
        case planarFire = "planar, fire"

        /// On the Elemental Plane of Air.
        case planarAir = "planar, air"

        /// On the Plane of Ooze.
        case planarOoze = "planar, ooze"

        /// On the Plane of Magma.
        case planarMagma = "planar, magma"

        /// On the Plane of Ash.
        case planarAsh = "planar, ash"

        /// On the Plane of Ice.
        case planarIce = "planar, ice"

        /// In the Elemental Chaos.
        case planarElementalChaos = "planar, elemental chaos"

        /// On the Ethereal Plane.
        case planarEthereal = "planar, ethereal"

        /// On the Astral Plane.
        case planarAstral = "planar, astral"

        /// In Arborea.
        case planarArborea = "planar, arborea"

        /// In Arcadia.
        case planarArcadia = "planar, arcadia"

        /// In the Beastlands.
        case planarBeastlands = "planar, beastlands"

        /// In Bytopia.
        case planarBytopia = "planar, bytopia"

        /// In Elysium.
        case planarElysium = "planar, elysium"

        /// On Mount Celestia.
        case planarMountCelestia = "planar, mount celestia"

        /// In Ysgard.
        case planarYsgard = "planar, ysgard"

        /// In the Abyss.
        case planarAbyss = "planar, abyss"

        /// In Acheron.
        case planarAcheron = "planar, acheron"

        /// In Carceri.
        case planarCarceri = "planar, carceri"

        /// In Gehenna.
        case planarGehenna = "planar, gehenna"

        /// In Hades.
        case planarHades = "planar, hades"

        /// In the Nine Hells.
        case planarNineHells = "planar, nine hells"

        /// In Pandemonium.
        case planarPandemonium = "planar, pandemonium"

        /// In Limbo.
        case planarLimbo = "planar, limbo"

        /// In Mechanus.
        case planarMechanus = "planar, mechanus"

        /// In the Outlands.
        case planarOutlands = "planar, outlands"

        /// In the Emerald Dream.
        case planarEmeraldDream = "planar, emerald dream"

        /// In the Twisting Nether.
        case planarTwistingNether = "planar, twisting nether"
    }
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
    case resource(Dice, value: Int? = nil)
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
    private enum Options: String {
        /// Any treasure.
        case any

        /// Treasure carried by an individual creature.
        case individual

        /// Magic items of the Arcana theme.
        case arcana

        /// Magic items of the Armaments theme.
        case armaments

        /// Magic items of the Implements theme.
        case implements

        /// Magic items of the Relics theme.
        case relics
    }
}
