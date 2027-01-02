//
//  Vehicle+ElementalAirship+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Vehicle.ElementalAirship: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case source
        case page
        case otherSources
        case referenceSources
        case reprintedAs
        case isLegacy = "legacy"
        case terrains = "terrain"
        case capCrew
        case capCrewNote
        case capPassenger
        case cargo = "capCargo"
        case paces = "pace"
        case speeds = "speed"
        case hull
        case cost
        case weapons = "weapon"
        case stations = "station"
        case token
        case tokenUrl
        case tokenHref
        case tokenHref3D = "tokenHref3d"
        case tokenCredit
        case isTokenCustom = "tokenCustom"
        case hasToken
        case hasFluff
        case hasFluffImages
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case copy = "_copy"

        /// Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case edition = "_edition"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        isLegacy = try container.decodeIfPresent(Bool.self, forKey: .isLegacy) ?? false
        terrains = try container.decodeIfPresent(Set<Vehicle.Terrain>.self, forKey: .terrains) ?? []
        // The capacity is beside the other properties, not in an object of its own.
        capacity = try Vehicle.Capacity(from: decoder)
        cargo = try container.decodeIfPresent(Vehicle.Cargo.self, forKey: .cargo)
        paces = try container.decodeIfPresent([Movement: Vehicle.Pace].self, forKey: .paces) ?? [:]
        speeds = try container.decodeIfPresent(Speeds.self, forKey: .speeds)
        hull = try container.decodeIfPresent(Vehicle.Hull.self, forKey: .hull)
        cost = try container.decodeIfPresent(Double.self, forKey: .cost).map(Cost.copper)
        weapons = try container.decodeIfPresent([Vehicle.Station].self, forKey: .weapons) ?? []
        stations = try container.decodeIfPresent([Vehicle.Station].self, forKey: .stations) ?? []
        token = try container.decodeIfPresent(CreatureToken.self, forKey: .token)
        tokenHref = try container.decodeTokenHrefIfPresent(forKey: .tokenHref, orURLForKey: .tokenUrl)
        tokenHref3D = try container.decodeIfPresent(MediaHref.self, forKey: .tokenHref3D)
        tokenCredit = try container.decodeIfPresent(String.self, forKey: .tokenCredit)
        isTokenCustom = try container.decodeIfPresent(Bool.self, forKey: .isTokenCustom) ?? false
        hasToken = try container.decodeIfPresent(Bool.self, forKey: .hasToken) ?? false
        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        copyOf = try container.decodeIfPresent(UID.self, forKey: .copyOf)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(isLegacy ? true : nil, forKey: .isLegacy)
        try container.encodeIfPresent(!terrains.isEmpty ? terrains : nil, forKey: .terrains)
        try capacity.encode(to: encoder)
        try container.encodeIfPresent(cargo, forKey: .cargo)
        try container.encodeIfPresent(!paces.isEmpty ? paces : nil, forKey: .paces)
        try container.encodeIfPresent(speeds, forKey: .speeds)
        try container.encodeIfPresent(hull, forKey: .hull)
        if case let .copper(copper)? = cost {
            try container.encode(copper, forKey: .cost)
        }
        try container.encodeIfPresent(!weapons.isEmpty ? weapons : nil, forKey: .weapons)
        try container.encodeIfPresent(!stations.isEmpty ? stations : nil, forKey: .stations)
        try container.encodeIfPresent(token, forKey: .token)
        try container.encodeIfPresent(tokenHref, forKey: .tokenHref)
        try container.encodeIfPresent(tokenHref3D, forKey: .tokenHref3D)
        try container.encodeIfPresent(tokenCredit, forKey: .tokenCredit)
        try container.encodeIfPresent(isTokenCustom ? true : nil, forKey: .isTokenCustom)
        try container.encodeIfPresent(hasToken ? true : nil, forKey: .hasToken)
        try container.encodeIfPresent(hasFluff ? true : nil, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages ? true : nil, forKey: .hasFluffImages)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
