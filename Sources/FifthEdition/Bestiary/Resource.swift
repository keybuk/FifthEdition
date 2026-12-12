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
    private enum Habitat: String {
        case any
        case underwater
        case coastal
        case mountain
        case grassland
        case hill
        case arctic
        case urban
        case forest
        case swamp
        case underdark
        case desert
        case badlands
        case farmland
        case planar
        case planarTransitive = "planar, transitive"
        case planarElemental = "planar, elemental"
        case planarInner = "planar, inner"
        case planarUpper = "planar, upper"
        case planarLower = "planar, lower"
        case planarFeywild = "planar, feywild"
        case planarShadowfell = "planar, shadowfell"
        case planarWater = "planar, water"
        case planarEarth = "planar, earth"
        case planarFire = "planar, fire"
        case planarAir = "planar, air"
        case planarOoze = "planar, ooze"
        case planarMagma = "planar, magma"
        case planarAsh = "planar, ash"
        case planarIce = "planar, ice"
        case planarElementalChaos = "planar, elemental chaos"
        case planarEthereal = "planar, ethereal"
        case planarAstral = "planar, astral"
        case planarArborea = "planar, arborea"
        case planarArcadia = "planar, arcadia"
        case planarBeastlands = "planar, beastlands"
        case planarBytopia = "planar, bytopia"
        case planarElysium = "planar, elysium"
        case planarMountCelestia = "planar, mount celestia"
        case planarYsgard = "planar, ysgard"
        case planarAbyss = "planar, abyss"
        case planarAcheron = "planar, acheron"
        case planarCarceri = "planar, carceri"
        case planarGehenna = "planar, gehenna"
        case planarHades = "planar, hades"
        case planarNineHells = "planar, nine hells"
        case planarPandemonium = "planar, pandemonium"
        case planarLimbo = "planar, limbo"
        case planarMechanus = "planar, mechanus"
        case planarOutlands = "planar, outlands"
        case planarEmeraldDream = "planar, emerald dream"
        case planarTwistingNether = "planar, twisting nether"
    }
}

/// Treasure awarded for defeating the creature.
@RawRepresentableOptions
public struct Treasure: CaseIterable, Codable, Equatable, Hashable, Sendable {
    private enum Options: String {
        case any
        case individual
        case arcana
        case armaments
        case implements
        case relics
    }
}
