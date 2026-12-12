//
//  Util.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/25.
//

import MemberwiseInit

public enum Proficiency: Equatable, Hashable, Sendable {
    case proficient
    case expertise
}

@MemberwiseInit(.public, _optionalsDefaultNil: true)
public struct Speed: Equatable, Hashable, Sendable {
    @MemberwiseInit(.public)
    public struct Alternate: Equatable, Hashable, Sendable {
        @Init(label: "_")
        public var speeds: [Mode: Set<Value>] = [:]
    }

    @MemberwiseInit(.public, _optionalsDefaultNil: true)
    public struct Choice: Equatable, Codable, Hashable, Sendable {
        public var from: Set<Mode>
        public var amount: Int
        public var note: String?
    }

    public enum Mode: String, CaseIterable, Codable, Sendable {
        case walk
        case burrow
        case climb
        case fly
        case swim
    }

    public enum Value: Equatable, Hashable, Sendable {
        case speed(Int)
        case conditional(Int, condition: String)
        case walkingSpeed
    }

    @Init(label: "_")
    public var speeds: [Mode: Value] = [:]

    public var canHover: Bool?

    public var choose: Choice?
    public var alternate: Alternate?
    public var hidden: Set<Mode>?

    public static var varies: Speed {
        Speed()
    }
}
