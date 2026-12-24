//
//  Navigation.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import Observation

/// What a window is displaying.
@MainActor
@Observable
final class Navigation {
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

    /// What is selected.
    var selection = ContentSelection()

    /// Displays content in the search results while they are shown, or otherwise in the list for its kind.
    /// - Parameter content: Content to display.
    func open(_ content: ReferencedContent) {
        let location = switch content {
        case let .action(rules): ContentLocation(kind: .actions, uid: rules.uid)
        case let .condition(rules): ContentLocation(kind: .conditions, uid: rules.uid)
        case let .creature(creature): ContentLocation(kind: .creatures, uid: creature.uid)
        case let .disease(rules): ContentLocation(kind: .diseases, uid: rules.uid)
        case let .language(rules): ContentLocation(kind: .languages, uid: rules.uid)
        case let .rule(rule): ContentLocation(kind: .rules, uid: rule.uid)
        case let .sense(rules): ContentLocation(kind: .senses, uid: rules.uid)
        case let .skill(rules): ContentLocation(kind: .skills, uid: rules.uid)
        case let .spell(spell): ContentLocation(kind: .spells, uid: spell.uid)
        case let .status(rules): ContentLocation(kind: .statuses, uid: rules.uid)
        case let .table(table): ContentLocation(kind: .tables, uid: table.uid)
        }

        if selection.isShowingSearchResults {
            selection.searchResult = location
        } else {
            selection.open(location)
        }
    }
}
