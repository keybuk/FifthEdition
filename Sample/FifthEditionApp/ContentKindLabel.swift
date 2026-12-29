//
//  ContentKindLabel.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import SwiftUI

/// Label with the title and symbol of a kind of content.
struct ContentKindLabel: View {
    /// Kind of content to name.
    private let kind: ContentKind

    /// Creates a label for a kind of content.
    /// - Parameter kind: Kind of content to name.
    init(_ kind: ContentKind) {
        self.kind = kind
    }

    var body: some View {
        switch kind {
        case .actions: Label("Actions", systemImage: "figure.run")
        case .adventures: Label("Adventures", systemImage: "map")
        case .backgrounds: Label("Backgrounds", systemImage: "person.text.rectangle")
        case .bastionFacilities: Label("Bastion Facilities", systemImage: "building.columns")
        case .books: Label("Books", systemImage: "books.vertical")
        case .boons: Label("Boons", systemImage: "gift")
        case .cards: Label("Cards", systemImage: "rectangle.portrait")
        case .characterOptions: Label("Character Options", systemImage: "person.crop.rectangle")
        case .classes: Label("Classes", systemImage: "shield")
        case .conditions: Label("Conditions", systemImage: "bandage")
        case .creatures: Label("Creatures", systemImage: "pawprint")
        case .cults: Label("Cults", systemImage: "person.3")
        case .decks: Label("Decks", systemImage: "rectangle.stack")
        case .deities: Label("Deities", systemImage: "sun.max")
        case .diseases: Label("Diseases", systemImage: "cross.vial")
        case .encounterTables: Label("Encounter Tables", systemImage: "shuffle")
        case .feats: Label("Feats", systemImage: "star")
        case .hazards: Label("Hazards", systemImage: "flame")
        case .itemMasteries: Label("Weapon Masteries", systemImage: "figure.fencing")
        case .itemProperties: Label("Item Properties", systemImage: "tag")
        case .items: Label("Items", systemImage: "bag")
        case .languages: Label("Languages", systemImage: "character.book.closed")
        case .legendaryGroups: Label("Legendary Groups", systemImage: "crown")
        case .nameTables: Label("Name Tables", systemImage: "signature")
        case .objects: Label("Objects", systemImage: "cube")
        case .optionalFeatures: Label("Optional Features", systemImage: "sparkles")
        case .psionics: Label("Psionics", systemImage: "brain.head.profile")
        case .recipes: Label("Recipes", systemImage: "fork.knife")
        case .rewards: Label("Rewards", systemImage: "medal")
        case .rules: Label("Rules", systemImage: "book.closed")
        case .senses: Label("Senses", systemImage: "eye")
        case .skills: Label("Skills", systemImage: "dice")
        case .species: Label("Species", systemImage: "person.2")
        case .spells: Label("Spells", systemImage: "wand.and.stars")
        case .statuses: Label("Statuses", systemImage: "heart.text.square")
        case .subclasses: Label("Subclasses", systemImage: "shield.lefthalf.filled")
        case .tables: Label("Tables", systemImage: "tablecells")
        case .traps: Label("Traps", systemImage: "exclamationmark.triangle")
        case .vehicles: Label("Vehicles", systemImage: "sailboat")
        case .vehicleUpgrades: Label("Vehicle Upgrades", systemImage: "wrench.and.screwdriver")
        }
    }
}

#Preview {
    List {
        ContentKindLabel(.creatures)
        ContentKindLabel(.spells)
    }
}
