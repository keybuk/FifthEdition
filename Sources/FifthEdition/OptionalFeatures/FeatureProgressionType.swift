//
//  FeatureProgressionType.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Type of features that a character can gain through a ``FeatureProgression``.
public protocol FeatureProgressionType: Equatable, Hashable, Sendable, TagCoding {}

extension FeatCategory: FeatureProgressionType {}

extension OptionalFeatureType: FeatureProgressionType {}
