//
//  ContentBrowser.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEditionUI
import SwiftUI

/// View displaying the kinds of content, a list of the content of the kind selected, and the content selected in it.
///
/// While there is a search, its results are another item beside the kinds, with a list of content of any kind.
struct ContentBrowser: View {
    /// Content to display.
    @Environment(Library.self) private var library

    /// What the window is displaying.
    @Environment(Navigation.self) private var navigation

    /// Kinds of content, in the order they are shown in the sidebar.
    private static let kinds: [ContentKind] = [
        .books,
        .adventures,
        .creatures,
        .legendaryGroups,
        .classes,
        .subclasses,
        .species,
        .backgrounds,
        .feats,
        .optionalFeatures,
        .characterOptions,
        .items,
        .itemProperties,
        .itemMasteries,
        .rewards,
        .decks,
        .cards,
        .objects,
        .vehicles,
        .vehicleUpgrades,
        .traps,
        .hazards,
        .bastionFacilities,
        .deities,
        .cults,
        .boons,
        .actions,
        .rules,
        .languages,
        .conditions,
        .diseases,
        .statuses,
        .senses,
        .skills,
        .spells,
        .psionics,
        .recipes,
        .tables,
        .encounterTables,
        .nameTables,
    ]

    /// Whether the sources to list are being chosen.
    @State private var isFiltering = false

    /// Content that matches the search, or `nil` until there has been a pause in changing it.
    @State private var searchResults: [SourceGroup<SearchResult>]?

    /// Creates a view of the content in the library.
    init() {}

    var body: some View {
        @Bindable var navigation = navigation

        NavigationSplitView {
            sidebar
                #if os(macOS)
                // The default width truncates "Search Results". Setting one on iPad would narrow the list in portrait.
                .navigationSplitViewColumnWidth(min: 180, ideal: 200)
                #endif
        } content: {
            list
                .navigationSplitViewColumnWidth(min: 200, ideal: 280)
                .searchable(text: $navigation.searchText)
                .searchPresentationToolbarBehavior(.avoidHidingContent)
                .toolbar {
                    ToolbarItem {
                        filterButton
                    }
                }
        } detail: {
            detail
                .toolbar {
                    ToolbarItemGroup {
                        historyButtons
                    }
                }
        }
        .task(id: navigation.searchText) { await search() }
    }

    /// Kinds of content, and the search results while there is a search.
    private var sidebar: some View {
        @Bindable var navigation = navigation

        return List(selection: $navigation.selection.sidebarItem) {
            if !navigation.searchText.isEmpty {
                Label("Search Results", systemImage: "magnifyingglass")
                    .tag(SidebarItem.searchResults)
            }

            ForEach(Self.kinds, id: \.self) { kind in
                ContentKindLabel(kind)
                    .tag(SidebarItem.content(kind))
            }
        }
    }

    /// List of the content of the kind selected, or of the search results.
    @ViewBuilder
    private var list: some View {
        @Bindable var navigation = navigation

        switch navigation.selection.sidebarItem {
        case .content(.actions):
            ContentList(groups: library.actions, selection: $navigation.selection[.actions]) { ContentRow($0) }
        case .content(.adventures):
            ContentList(
                groups: library.adventures,
                hasSections: false,
                selection: $navigation.selection[.adventures],
            ) { ContentRow($0) }
        case .content(.backgrounds):
            ContentList(groups: library.backgrounds, selection: $navigation.selection[.backgrounds]) { ContentRow($0) }
        case .content(.bastionFacilities):
            ContentList(groups: library.bastionFacilities, selection: $navigation.selection[.bastionFacilities]) {
                ContentRow($0)
            }
        case .content(.books):
            ContentList(groups: library.books, hasSections: false, selection: $navigation.selection[.books]) {
                ContentRow($0)
            }
        case .content(.boons):
            ContentList(groups: library.boons, selection: $navigation.selection[.boons]) { ContentRow($0) }
        case .content(.cards):
            ContentList(groups: library.cards, selection: $navigation.selection[.cards]) { ContentRow($0) }
        case .content(.characterOptions):
            ContentList(groups: library.characterOptions, selection: $navigation.selection[.characterOptions]) {
                ContentRow($0)
            }
        case .content(.classes):
            ContentList(groups: library.characterClasses, selection: $navigation.selection[.classes]) { ContentRow($0) }
        case .content(.conditions):
            ContentList(groups: library.conditions, selection: $navigation.selection[.conditions]) { ContentRow($0) }
        case .content(.creatures):
            ContentList(groups: library.creatures, selection: $navigation.selection[.creatures]) { CreatureRow($0) }
        case .content(.cults):
            ContentList(groups: library.cults, selection: $navigation.selection[.cults]) { ContentRow($0) }
        case .content(.decks):
            ContentList(groups: library.decks, selection: $navigation.selection[.decks]) { ContentRow($0) }
        case .content(.deities):
            ContentList(groups: library.deities, selection: $navigation.selection[.deities]) { ContentRow($0) }
        case .content(.diseases):
            ContentList(groups: library.diseases, selection: $navigation.selection[.diseases]) { ContentRow($0) }
        case .content(.encounterTables):
            ContentList(groups: library.encounterTables, selection: $navigation.selection[.encounterTables]) {
                ContentRow($0)
            }
        case .content(.feats):
            ContentList(groups: library.feats, selection: $navigation.selection[.feats]) { ContentRow($0) }
        case .content(.hazards):
            ContentList(groups: library.hazards, selection: $navigation.selection[.hazards]) { ContentRow($0) }
        case .content(.itemMasteries):
            ContentList(groups: library.itemMasteries, selection: $navigation.selection[.itemMasteries]) {
                ContentRow($0)
            }
        case .content(.itemProperties):
            ContentList(groups: library.itemProperties, selection: $navigation.selection[.itemProperties]) {
                ContentRow($0)
            }
        case .content(.items):
            ContentList(groups: library.items, selection: $navigation.selection[.items]) { ContentRow($0) }
        case .content(.languages):
            ContentList(groups: library.languages, selection: $navigation.selection[.languages]) { ContentRow($0) }
        case .content(.legendaryGroups):
            ContentList(groups: library.legendaryGroups, selection: $navigation.selection[.legendaryGroups]) {
                ContentRow($0)
            }
        case .content(.nameTables):
            ContentList(groups: library.nameTables, selection: $navigation.selection[.nameTables]) { ContentRow($0) }
        case .content(.objects):
            ContentList(groups: library.objects, selection: $navigation.selection[.objects]) { ContentRow($0) }
        case .content(.optionalFeatures):
            ContentList(groups: library.optionalFeatures, selection: $navigation.selection[.optionalFeatures]) {
                ContentRow($0)
            }
        case .content(.psionics):
            ContentList(groups: library.psionics, selection: $navigation.selection[.psionics]) { ContentRow($0) }
        case .content(.recipes):
            ContentList(groups: library.recipes, selection: $navigation.selection[.recipes]) { ContentRow($0) }
        case .content(.rewards):
            ContentList(groups: library.rewards, selection: $navigation.selection[.rewards]) { ContentRow($0) }
        case .content(.rules):
            ContentList(groups: library.rules, selection: $navigation.selection[.rules]) { ContentRow($0) }
        case .content(.senses):
            ContentList(groups: library.senses, selection: $navigation.selection[.senses]) { ContentRow($0) }
        case .content(.skills):
            ContentList(groups: library.skills, selection: $navigation.selection[.skills]) { ContentRow($0) }
        case .content(.species):
            ContentList(groups: library.species, selection: $navigation.selection[.species]) { ContentRow($0) }
        case .content(.spells):
            ContentList(groups: library.spells, selection: $navigation.selection[.spells]) { ContentRow($0) }
        case .content(.statuses):
            ContentList(groups: library.statuses, selection: $navigation.selection[.statuses]) { ContentRow($0) }
        case .content(.subclasses):
            ContentList(groups: library.subclasses, selection: $navigation.selection[.subclasses]) { ContentRow($0) }
        case .content(.tables):
            ContentList(groups: library.tables, selection: $navigation.selection[.tables]) { ContentRow($0) }
        case .content(.traps):
            ContentList(groups: library.traps, selection: $navigation.selection[.traps]) { ContentRow($0) }
        case .content(.vehicles):
            ContentList(groups: library.vehicles, selection: $navigation.selection[.vehicles]) { ContentRow($0) }
        case .content(.vehicleUpgrades):
            ContentList(groups: library.vehicleUpgrades, selection: $navigation.selection[.vehicleUpgrades]) {
                ContentRow($0)
            }
        case .searchResults:
            if let searchResults {
                ContentList(groups: searchResults, id: \.id, selection: $navigation.selection.searchResult) {
                    SearchResultRow($0)
                }
            } else {
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        case nil:
            EmptyView()
        }
    }

    /// Finds the content that matches the search, once there has been a pause in changing it.
    ///
    /// The results of the last search are kept until then.
    private func search() async {
        guard !navigation.searchText.isEmpty else {
            searchResults = nil
            return
        }

        // Listing thousands of results takes long enough that doing so for each key typed falls behind the typing. A
        // further change cancels the task.
        do { try await Task.sleep(for: .milliseconds(250)) } catch { return }
        searchResults = library.searchResults(for: navigation.searchText)
    }

    /// Button that shows the sources whose content can be listed.
    private var filterButton: some View {
        @Bindable var navigation = navigation

        return Button {
            isFiltering = true
        } label: {
            Label(
                "Filter Sources",
                systemImage: navigation.hiddenSources.isEmpty
                    ? "line.3.horizontal.decrease.circle" : "line.3.horizontal.decrease.circle.fill",
            )
        }
        .popover(isPresented: $isFiltering) {
            SourceFilter(sources: library.sources, hiddenSources: $navigation.hiddenSources)
                .frame(idealWidth: 320, idealHeight: 480)
                .presentationCompactAdaptation(.popover)
        }
    }

    /// Buttons that go back and forward through the content that has been displayed.
    @ViewBuilder
    private var historyButtons: some View {
        Button("Back", systemImage: "chevron.backward") {
            navigation.goBack()
        }
        .keyboardShortcut("[")
        .disabled(!navigation.canGoBack)

        Button("Forward", systemImage: "chevron.forward") {
            navigation.goForward()
        }
        .keyboardShortcut("]")
        .disabled(!navigation.canGoForward)
    }

    /// Content selected in the list.
    @ViewBuilder
    private var detail: some View {
        let location = navigation.selection.location

        switch location?.kind {
        case .actions:
            ContentDetail(groups: library.actions, selection: location?.identity) { RulesDetail(RulesEntry($0)) }
        case .adventures:
            CorpusDetail(groups: library.adventures, location: location) { AdventureDetail(adventure: $0) }
        case .backgrounds:
            ContentDetail(groups: library.backgrounds, selection: location?.identity) {
                BackgroundDetail(background: $0)
            }
        case .bastionFacilities:
            ContentDetail(groups: library.bastionFacilities, selection: location?.identity) {
                BastionFacilityDetail(facility: $0)
            }
        case .books:
            CorpusDetail(groups: library.books, location: location) { BookDetail(book: $0) }
        case .boons:
            ContentDetail(groups: library.boons, selection: location?.identity) { BoonDetail(boon: $0) }
        case .cards:
            ContentDetail(groups: library.cards, selection: location?.identity) { CardDetail(card: $0) }
        case .characterOptions:
            ContentDetail(groups: library.characterOptions, selection: location?.identity) {
                CharacterOptionDetail(option: $0)
            }
        case .classes:
            ContentDetail(groups: library.characterClasses, selection: location?.identity) {
                CharacterClassDetail(characterClass: $0)
            }
        case .conditions:
            ContentDetail(groups: library.conditions, selection: location?.identity) { RulesDetail(RulesEntry($0)) }
        case .creatures:
            ContentDetail(groups: library.creatures, selection: location?.identity) { CreatureDetail(creature: $0) }
        case .cults:
            ContentDetail(groups: library.cults, selection: location?.identity) { CultDetail(cult: $0) }
        case .decks:
            ContentDetail(groups: library.decks, selection: location?.identity) { DeckDetail(deck: $0) }
        case .deities:
            ContentDetail(groups: library.deities, selection: location?.identity) { DeityDetail(deity: $0) }
        case .diseases:
            ContentDetail(groups: library.diseases, selection: location?.identity) { RulesDetail(RulesEntry($0)) }
        case .encounterTables:
            ContentDetail(groups: library.encounterTables, selection: location?.identity) { TableDetail(group: $0) }
        case .feats:
            ContentDetail(groups: library.feats, selection: location?.identity) { FeatDetail(feat: $0) }
        case .hazards:
            ContentDetail(groups: library.hazards, selection: location?.identity) { HazardDetail(hazard: $0) }
        case .itemMasteries:
            ContentDetail(groups: library.itemMasteries, selection: location?.identity) { RulesDetail(RulesEntry($0)) }
        case .itemProperties:
            ContentDetail(groups: library.itemProperties, selection: location?.identity) { RulesDetail(RulesEntry($0)) }
        case .items:
            ContentDetail(groups: library.items, selection: location?.identity) { ItemDetail(item: $0) }
        case .languages:
            ContentDetail(groups: library.languages, selection: location?.identity) { RulesDetail(RulesEntry($0)) }
        case .legendaryGroups:
            ContentDetail(groups: library.legendaryGroups, selection: location?.identity) {
                LegendaryGroupDetail(legendaryGroup: $0)
            }
        case .nameTables:
            ContentDetail(groups: library.nameTables, selection: location?.identity) { TableDetail(group: $0) }
        case .objects:
            ContentDetail(groups: library.objects, selection: location?.identity) { ObjectDetail(object: $0) }
        case .optionalFeatures:
            ContentDetail(groups: library.optionalFeatures, selection: location?.identity) {
                OptionalFeatureDetail(feature: $0)
            }
        case .psionics:
            ContentDetail(groups: library.psionics, selection: location?.identity) { PsionicDetail(psionic: $0) }
        case .recipes:
            ContentDetail(groups: library.recipes, selection: location?.identity) { RecipeDetail(recipe: $0) }
        case .rewards:
            ContentDetail(groups: library.rewards, selection: location?.identity) { RewardDetail(reward: $0) }
        case .rules:
            ContentDetail(groups: library.rules, selection: location?.identity) { RulesDetail(RulesEntry($0)) }
        case .senses:
            ContentDetail(groups: library.senses, selection: location?.identity) { RulesDetail(RulesEntry($0)) }
        case .skills:
            ContentDetail(groups: library.skills, selection: location?.identity) { RulesDetail(RulesEntry($0)) }
        case .species:
            ContentDetail(groups: library.species, selection: location?.identity) { SpeciesDetail(species: $0) }
        case .spells:
            ContentDetail(groups: library.spells, selection: location?.identity) { SpellDetail(spell: $0) }
        case .statuses:
            ContentDetail(groups: library.statuses, selection: location?.identity) { RulesDetail(RulesEntry($0)) }
        case .subclasses:
            ContentDetail(groups: library.subclasses, selection: location?.identity) { SubclassDetail(subclass: $0) }
        case .tables:
            ContentDetail(groups: library.tables, selection: location?.identity) { TableDetail(table: $0) }
        case .traps:
            ContentDetail(groups: library.traps, selection: location?.identity) { TrapDetail(trap: $0) }
        case .vehicles:
            ContentDetail(groups: library.vehicles, selection: location?.identity) { VehicleDetail(vehicle: $0) }
        case .vehicleUpgrades:
            ContentDetail(groups: library.vehicleUpgrades, selection: location?.identity) {
                VehicleUpgradeDetail(vehicleUpgrade: $0)
            }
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
