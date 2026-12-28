//
//  AreaTag.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

/// Tag for a shape of area or kind of target a spell affects, used for filtering.
public enum AreaTag: String, CaseIterable, Codable, Sendable {
    /// Spell affects a single target.
    case singleTarget

    /// Spell affects multiple targets.
    case multipleTargets

    /// Spell affects a circular area.
    case circle

    /// Spell affects a cone.
    case cone

    /// Spell affects a cube.
    case cube

    /// Spell affects a cylinder.
    case cylinder

    /// Spell affects a hemisphere.
    case hemisphere

    /// Spell affects an emanation from its origin.
    case emanation

    /// Spell affects a line.
    case line

    /// Spell affects a sphere.
    case sphere

    /// Spell affects a square area.
    case square

    /// Spell creates a wall.
    case wall
}
