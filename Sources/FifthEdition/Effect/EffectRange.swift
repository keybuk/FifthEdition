//
//  EffectRange.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import MemberwiseInit

/// Range of an effect, such as a spell.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct EffectRange: Equatable, Hashable, Sendable {
    /// Shape of the range.
    @Init(label: "_")
    public var shape: EffectShape

    /// Distance of the range, which is `nil` when the effect describes its own range.
    public var distance: EffectDistance?
}
