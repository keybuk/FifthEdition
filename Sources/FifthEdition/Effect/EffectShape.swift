//
//  EffectShape.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

/// Shape of the range or area of an effect, such as a spell.
public enum EffectShape: String, CaseIterable, Codable, Sendable {
    /// A point within range.
    case point

    /// A line extending from its origin.
    case line

    /// A cube.
    case cube

    /// A cone extending from its origin.
    case cone

    /// An emanation extending from its origin.
    case emanation

    /// A radius around its origin.
    case radius

    /// A sphere.
    case sphere

    /// A hemisphere.
    case hemisphere

    /// A cylinder.
    case cylinder

    /// A shape described by the rules text.
    case special
}
