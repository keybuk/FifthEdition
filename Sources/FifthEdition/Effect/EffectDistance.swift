//
//  EffectDistance.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

/// Distance of the range of an effect, such as a spell.
public enum EffectDistance: Equatable, Hashable, Sendable {
    /// Distance in feet.
    case feet(Int)

    /// Distance in yards.
    case yards(Int)

    /// Distance in miles.
    case miles(Int)

    /// Distance in a unit from homebrew, such as "squares", with no amount when the unit is the whole of the distance.
    case custom(Int?, unit: String)

    /// Range of "Self", originating from the caster.
    case caster

    /// Range of "Touch".
    case touch

    /// Anywhere within sight.
    case sight

    /// Anywhere on the same plane of existence.
    case plane

    /// Unlimited distance.
    case unlimited
}
