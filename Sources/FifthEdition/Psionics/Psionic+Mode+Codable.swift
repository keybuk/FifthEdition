//
//  Psionic+Mode+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

extension Psionic.Mode: Codable {
    enum CodingKeys: String, CodingKey {
        case cost
        case concentration
        case name
        case entries
        case submodes
    }

    enum CostCodingKeys: String, CodingKey {
        case minimum = "min"
        case maximum = "max"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if container.contains(.cost) {
            // {"min": 1, "max": 7}
            let costContainer = try container.nestedContainer(keyedBy: CostCodingKeys.self, forKey: .cost)
            let minimum = try costContainer.decode(Int.self, forKey: .minimum)
            let maximum = try costContainer.decode(Int.self, forKey: .maximum)
            guard minimum <= maximum else {
                throw DecodingError.dataCorruptedError(
                    forKey: .maximum,
                    in: costContainer,
                    debugDescription: "Maximum is less than minimum: \(maximum)",
                )
            }
            cost = minimum...maximum
        }
        concentration = try container.decodeIfPresent(Concentration.self, forKey: .concentration)
        name = try container.decode(String.self, forKey: .name)
        entries = try container.decode([Entry].self, forKey: .entries)
        submodes = try container.decodeIfPresent([Self].self, forKey: .submodes) ?? []
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        if let cost {
            var costContainer = container.nestedContainer(keyedBy: CostCodingKeys.self, forKey: .cost)
            try costContainer.encode(cost.lowerBound, forKey: .minimum)
            try costContainer.encode(cost.upperBound, forKey: .maximum)
        }
        try container.encodeIfPresent(concentration, forKey: .concentration)
        try container.encode(name, forKey: .name)
        try container.encode(entries, forKey: .entries)
        try container.encodeIfPresent(!submodes.isEmpty ? submodes : nil, forKey: .submodes)
    }
}

extension Psionic.Mode.Concentration: Codable {
    enum CodingKeys: String, CodingKey {
        case number = "duration"
        case unit
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        number = try container.decode(Int.self, forKey: .number)
        unit = try container.decode(EffectDuration.Unit.self, forKey: .unit, configuration: .tag)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(number, forKey: .number)
        try container.encode(unit, forKey: .unit, configuration: .tag)
    }
}
