//
//  Sense.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/20/26.
//

import RawRepresentableOptions

/// Sense.
///
/// Some creatures have special senses that help them perceive things in certain situations
@RawRepresentableOptions
public struct Sense: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Perceives its surroundings without relying on sight.
    public static var blindsight: Self

    /// Sees in dim light and darkness.
    public static var darkvision: Self

    /// Darkvision with a greater range.
    @Option("superior darkvision") public static var superiorDarkvision: Self

    /// Senses vibrations through the ground.
    public static var tremorsense: Self

    /// Sees things as they truly are.
    public static var truesight: Self
}
