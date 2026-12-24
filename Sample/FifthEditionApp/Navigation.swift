//
//  Navigation.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import Observation

/// What a window is displaying, and has displayed.
@MainActor
@Observable
final class Navigation {
    /// Selections that can be gone back to, with the most recent last.
    private var backSelections: [ContentSelection] = []

    /// What is selected, without a change to it being added to the history.
    private var currentSelection = ContentSelection()

    /// Selections that can be gone forward to, with the next last.
    private var forwardSelections: [ContentSelection] = []

    /// Identifiers of the sources whose content isn't listed.
    var hiddenSources: Set<String> = []

    /// Text that the names of the search results contain, or an empty string when there is no search.
    ///
    /// Changing this shows the search results, and clearing it returns to the content of a kind.
    var searchText = "" {
        didSet {
            guard searchText != oldValue else { return }
            if searchText.isEmpty { selection.stopSearching() } else { selection.startSearching() }
        }
    }

    /// Whether there is content to go back to.
    var canGoBack: Bool {
        !backSelections.isEmpty
    }

    /// Whether there is content to go forward to.
    var canGoForward: Bool {
        !forwardSelections.isEmpty
    }

    /// What is selected.
    ///
    /// Displaying other content by changing this allows going back to the content it replaces.
    var selection: ContentSelection {
        get {
            currentSelection
        }
        set {
            let location = newValue.location
            if currentSelection.location == nil, location != nil, location == backSelections.last?.location {
                // Going back to the list that content was selected in displays the same content, not other content.
                backSelections.removeLast()
            } else if location != currentSelection.location {
                if currentSelection.location != nil {
                    backSelections.append(currentSelection)
                }

                // A list with nothing selected isn't content, so looking at one doesn't lose the way forward.
                if location != nil {
                    forwardSelections = []
                }
            }
            currentSelection = newValue
        }
    }

    /// Displays the content that was displayed before this.
    func goBack() {
        guard let selection = backSelections.popLast() else { return }
        if currentSelection.location != nil {
            forwardSelections.append(currentSelection)
        }
        restore(selection)
    }

    /// Displays the content that was displayed before going back.
    func goForward() {
        guard let selection = forwardSelections.popLast() else { return }
        if currentSelection.location != nil {
            backSelections.append(currentSelection)
        }
        restore(selection)
    }

    /// Displays content in the search results while they are shown, or otherwise in the list for its kind.
    /// - Parameter content: Content to display.
    func open(_ content: ReferencedContent) {
        let location = switch content {
        case let .action(rules): ContentLocation(kind: .actions, uid: rules.uid)
        case let .background(background): ContentLocation(kind: .backgrounds, uid: background.uid)
        case let .characterOption(characterOption): ContentLocation(kind: .characterOptions, uid: characterOption.uid)
        case let .condition(rules): ContentLocation(kind: .conditions, uid: rules.uid)
        case let .creature(creature): ContentLocation(kind: .creatures, uid: creature.uid)
        case let .disease(rules): ContentLocation(kind: .diseases, uid: rules.uid)
        case let .feat(feat): ContentLocation(kind: .feats, uid: feat.uid)
        case let .hazard(hazard): ContentLocation(kind: .hazards, uid: hazard.uid)
        case let .item(item): ContentLocation(kind: .items, uid: item.uid)
        case let .itemMastery(itemMastery): ContentLocation(kind: .itemMasteries, uid: itemMastery.uid)
        case let .itemProperty(itemProperty): ContentLocation(kind: .itemProperties, uid: itemProperty.uid)
        case let .language(rules): ContentLocation(kind: .languages, uid: rules.uid)
        case let .legendaryGroup(legendaryGroup): ContentLocation(kind: .legendaryGroups, uid: legendaryGroup.uid)
        case let .object(object): ContentLocation(kind: .objects, uid: object.uid)
        case let .optionalFeature(optionalFeature): ContentLocation(kind: .optionalFeatures, uid: optionalFeature.uid)
        case let .rule(rule): ContentLocation(kind: .rules, uid: rule.uid)
        case let .sense(rules): ContentLocation(kind: .senses, uid: rules.uid)
        case let .skill(rules): ContentLocation(kind: .skills, uid: rules.uid)
        case let .species(species): ContentLocation(kind: .species, uid: species.uid)
        case let .spell(spell): ContentLocation(kind: .spells, uid: spell.uid)
        case let .status(rules): ContentLocation(kind: .statuses, uid: rules.uid)
        case let .table(table): ContentLocation(kind: .tables, uid: table.uid)
        case let .trap(trap): ContentLocation(kind: .traps, uid: trap.uid)
        case let .vehicle(vehicle): ContentLocation(kind: .vehicles, uid: vehicle.uid)
        case let .vehicleUpgrade(vehicleUpgrade): ContentLocation(kind: .vehicleUpgrades, uid: vehicleUpgrade.uid)
        }

        if selection.isShowingSearchResults {
            selection.searchResult = location
        } else {
            selection.open(location)
        }
    }

    /// Displays the content of an earlier selection, in the list that it was selected in.
    ///
    /// Content selected in the search results is displayed in the list for its kind when there is no longer a search.
    /// - Parameter selection: Selection to return to.
    private func restore(_ selection: ContentSelection) {
        guard let location = selection.location else { return }
        if selection.isShowingSearchResults, !searchText.isEmpty {
            currentSelection.searchResult = location
            currentSelection.sidebarItem = .searchResults
        } else {
            currentSelection.open(location)
        }
    }
}
