//
//  EffectShape.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

/// Shape of the range or area of an effect, such as a spell.
public enum EffectShape: String, CaseIterable, Codable, Sendable {
    case point
    case line
    case cube
    case cone
    case emanation
    case radius
    case sphere
    case hemisphere
    case cylinder
    case special
}
