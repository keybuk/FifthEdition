//
//  ContentBrowser.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEditionUI
import SwiftUI

/// View displaying the kinds of content, a list of the content of the kind selected, and the content selected in it.
struct ContentBrowser: View {
    /// Content to display.
    @Environment(Library.self) private var library

    /// What the window is displaying.
    @Environment(Navigation.self) private var navigation

    /// Creates a view of the content in the library.
    init() {}

    var body: some View {
        NavigationSplitView {
            sidebar
        } content: {
            list
                .navigationSplitViewColumnWidth(min: 200, ideal: 280)
        } detail: {
            detail
        }
    }

    /// Kinds of content.
    private var sidebar: some View {
        @Bindable var navigation = navigation

        return List(selection: $navigation.kind) {
            Label("Creatures", systemImage: "pawprint")
                .tag(ContentKind.creatures)
            Label("Actions", systemImage: "figure.run")
                .tag(ContentKind.actions)
            Label("Rules", systemImage: "book.closed")
                .tag(ContentKind.rules)
            Label("Languages", systemImage: "character.book.closed")
                .tag(ContentKind.languages)
            Label("Conditions", systemImage: "bandage")
                .tag(ContentKind.conditions)
            Label("Diseases", systemImage: "cross.vial")
                .tag(ContentKind.diseases)
            Label("Statuses", systemImage: "heart.text.square")
                .tag(ContentKind.statuses)
            Label("Senses", systemImage: "eye")
                .tag(ContentKind.senses)
            Label("Skills", systemImage: "dice")
                .tag(ContentKind.skills)
            Label("Spells", systemImage: "wand.and.stars")
                .tag(ContentKind.spells)
            Label("Tables", systemImage: "tablecells")
                .tag(ContentKind.tables)
        }
    }

    /// List of the content of the kind selected.
    @ViewBuilder
    private var list: some View {
        @Bindable var navigation = navigation

        switch navigation.kind {
        case .actions:
            ContentList(groups: library.actions, selection: $navigation.action) { ContentRow($0) }
        case .conditions:
            ContentList(groups: library.conditions, selection: $navigation.condition) { ContentRow($0) }
        case .creatures:
            ContentList(groups: library.creatures, selection: $navigation.creature) { CreatureRow($0) }
        case .diseases:
            ContentList(groups: library.diseases, selection: $navigation.disease) { ContentRow($0) }
        case .languages:
            ContentList(groups: library.languages, selection: $navigation.language) { ContentRow($0) }
        case .rules:
            ContentList(groups: library.rules, selection: $navigation.rule) { ContentRow($0) }
        case .senses:
            ContentList(groups: library.senses, selection: $navigation.sense) { ContentRow($0) }
        case .skills:
            ContentList(groups: library.skills, selection: $navigation.skill) { ContentRow($0) }
        case .spells:
            ContentList(groups: library.spells, selection: $navigation.spell) { ContentRow($0) }
        case .statuses:
            ContentList(groups: library.statuses, selection: $navigation.status) { ContentRow($0) }
        case .tables:
            ContentList(groups: library.tables, selection: $navigation.table) { ContentRow($0) }
        case nil:
            EmptyView()
        }
    }

    /// Content selected in the list.
    @ViewBuilder
    private var detail: some View {
        switch navigation.kind {
        case .actions:
            ContentDetail(groups: library.actions, selection: navigation.action) { RulesDetail(RulesEntry($0)) }
        case .conditions:
            ContentDetail(groups: library.conditions, selection: navigation.condition) { RulesDetail(RulesEntry($0)) }
        case .creatures:
            ContentDetail(groups: library.creatures, selection: navigation.creature) { CreatureDetail(creature: $0) }
        case .diseases:
            ContentDetail(groups: library.diseases, selection: navigation.disease) { RulesDetail(RulesEntry($0)) }
        case .languages:
            ContentDetail(groups: library.languages, selection: navigation.language) { RulesDetail(RulesEntry($0)) }
        case .rules:
            ContentDetail(groups: library.rules, selection: navigation.rule) { RulesDetail(RulesEntry($0)) }
        case .senses:
            ContentDetail(groups: library.senses, selection: navigation.sense) { RulesDetail(RulesEntry($0)) }
        case .skills:
            ContentDetail(groups: library.skills, selection: navigation.skill) { RulesDetail(RulesEntry($0)) }
        case .spells:
            ContentDetail(groups: library.spells, selection: navigation.spell) { SpellDetail(spell: $0) }
        case .statuses:
            ContentDetail(groups: library.statuses, selection: navigation.status) { RulesDetail(RulesEntry($0)) }
        case .tables:
            ContentDetail(groups: library.tables, selection: navigation.table) { TableDetail(table: $0) }
        case nil:
            ContentUnavailableView("No Selection", systemImage: "book")
        }
    }
}

#Preview {
    ContentBrowser()
        .environment(Library())
        .environment(Navigation())
        .environment(PopoverQueue())
}
