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

    /// Number of times that a location has been opened or returned to.
    ///
    /// Opening the location that is already displayed changes only this, and scrolls to it again.
    private(set) var openCount = 0

    /// Identifiers of the sources whose content isn't listed.
    var hiddenSources: Set<String> = []

    /// Image shown over the whole window, or `nil` when none is.
    var presentedImage: PresentedImage?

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
        case let .action(rules): WindowLocation(kind: .actions, identity: rules.identity)
        case let .background(background): WindowLocation(kind: .backgrounds, identity: background.identity)
        case let .bastionFacility(bastionFacility): WindowLocation(
                kind: .bastionFacilities,
                identity: bastionFacility.identity,
            )
        case let .boon(boon): WindowLocation(kind: .boons, identity: boon.identity)
        case let .card(card): WindowLocation(kind: .cards, identity: card.identity)
        case let .characterOption(characterOption): WindowLocation(
                kind: .characterOptions,
                identity: characterOption.identity,
            )
        // A feature is displayed with the rest of its class or subclass.
        case let .classFeature(feature): WindowLocation(kind: .classes, identity: .uid(feature.characterClass))
        case let .condition(rules): WindowLocation(kind: .conditions, identity: rules.identity)
        case let .creature(creature): WindowLocation(kind: .creatures, identity: creature.identity)
        case let .cult(cult): WindowLocation(kind: .cults, identity: cult.identity)
        case let .deck(deck): WindowLocation(kind: .decks, identity: deck.identity)
        case let .deity(deity): WindowLocation(kind: .deities, identity: deity.identity)
        case let .disease(rules): WindowLocation(kind: .diseases, identity: rules.identity)
        case let .feat(feat): WindowLocation(kind: .feats, identity: feat.identity)
        case let .hazard(hazard): WindowLocation(kind: .hazards, identity: hazard.identity)
        case let .item(item): WindowLocation(kind: .items, identity: item.identity)
        case let .itemMastery(itemMastery): WindowLocation(kind: .itemMasteries, identity: itemMastery.identity)
        case let .itemProperty(itemProperty): WindowLocation(kind: .itemProperties, identity: itemProperty.identity)
        case let .language(rules): WindowLocation(kind: .languages, identity: rules.identity)
        case let .legendaryGroup(legendaryGroup): WindowLocation(
                kind: .legendaryGroups,
                identity: legendaryGroup.identity,
            )
        case let .object(object): WindowLocation(kind: .objects, identity: object.identity)
        case let .optionalFeature(optionalFeature): WindowLocation(
                kind: .optionalFeatures,
                identity: optionalFeature.identity,
            )
        case let .psionic(psionic): WindowLocation(kind: .psionics, identity: psionic.identity)
        case let .recipe(recipe): WindowLocation(kind: .recipes, identity: recipe.identity)
        case let .reward(reward): WindowLocation(kind: .rewards, identity: reward.identity)
        case let .rule(rule): WindowLocation(kind: .rules, identity: rule.identity)
        case let .sense(rules): WindowLocation(kind: .senses, identity: rules.identity)
        case let .skill(rules): WindowLocation(kind: .skills, identity: rules.identity)
        case let .species(species): WindowLocation(kind: .species, identity: species.identity)
        case let .spell(spell): WindowLocation(kind: .spells, identity: spell.identity)
        case let .status(rules): WindowLocation(kind: .statuses, identity: rules.identity)
        case let .subclass(subclass): WindowLocation(kind: .subclasses, identity: subclass.identity)
        case let .subclassFeature(feature): WindowLocation(kind: .subclasses, identity: .subclass(feature.subclass))
        case let .table(table): WindowLocation(kind: .tables, identity: table.identity)
        case let .trap(trap): WindowLocation(kind: .traps, identity: trap.identity)
        case let .vehicle(vehicle): WindowLocation(kind: .vehicles, identity: vehicle.identity)
        case let .vehicleUpgrade(vehicleUpgrade): WindowLocation(
                kind: .vehicleUpgrades,
                identity: vehicleUpgrade.identity,
            )
        }

        open(location)
    }

    /// Displays a location with the search results while they are shown, or otherwise in the list for its kind.
    /// - Parameter location: Location to display.
    func open(_ location: WindowLocation) {
        openCount += 1
        if selection.isShowingSearchResults {
            selection.openInSearchResults(location)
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

        openCount += 1
        if selection.isShowingSearchResults, !searchText.isEmpty {
            currentSelection.openInSearchResults(location)
        } else {
            currentSelection.open(location)
        }
    }
}
