//
//  ContentView.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import SwiftUI

/// View of a window, displaying the content of a 5etools source directory.
struct ContentView: View {
    /// Error reading the directory, or `nil` when there isn't one to show.
    @State private var error: LoadError?

    /// Whether the Open dialog is shown.
    @State private var isOpening = false

    /// Content being displayed.
    @State private var library = Library()

    /// What the window is displaying.
    @State private var navigation = Navigation()

    /// Creates a view with no content.
    init() {}

    var body: some View {
        content
            .environment(library)
            .environment(navigation)
            .focusedSceneValue(\.isOpening, library.isLoading ? nil : $isOpening)
            .fileImporter(isPresented: $isOpening, allowedContentTypes: [.folder]) { result in
                // Failing to choose a directory needs no more explanation than the dialog gave.
                guard case let .success(directory) = result else { return }
                load(from: directory)
            }
            .alert(isPresented: isShowingError, error: error) { _ in
                Button("OK") {}
            } message: { error in
                Text(verbatim: error.recoverySuggestion ?? "")
            }
    }

    /// Tabs for each kind of content, or what to show before there is any.
    @ViewBuilder
    private var content: some View {
        if library.isLoading {
            ProgressView("Loading…")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        } else if library.isEmpty {
            ContentUnavailableView {
                Label("No Data", systemImage: "books.vertical")
            } description: {
                Text("Open the 5etools-src directory to browse its content.")
            } actions: {
                Button("Open…") {
                    isOpening = true
                }
            }
        } else {
            TabView(selection: $navigation.tab) {
                Tab("Creatures", systemImage: "pawprint", value: .creatures) {
                    CreatureBrowser(groups: library.creatures, selection: $navigation.creature)
                }
                Tab("Actions", systemImage: "figure.run", value: .actions) {
                    ActionBrowser(groups: library.actions, selection: $navigation.action)
                }
                Tab("Rules", systemImage: "book.closed", value: .rules) {
                    RuleBrowser(groups: library.rules, selection: $navigation.rule)
                }
                Tab("Languages", systemImage: "character.book.closed", value: .languages) {
                    LanguageBrowser(groups: library.languages, selection: $navigation.language)
                }
                // No more than ten tabs can be listed without grouping them.
                Group {
                    Tab("Conditions", systemImage: "bandage", value: ContentTab.conditions) {
                        ConditionBrowser(groups: library.conditions, selection: $navigation.condition)
                    }
                    Tab("Diseases", systemImage: "cross.vial", value: ContentTab.diseases) {
                        DiseaseBrowser(groups: library.diseases, selection: $navigation.disease)
                    }
                    Tab("Statuses", systemImage: "heart.text.square", value: ContentTab.statuses) {
                        StatusBrowser(groups: library.statuses, selection: $navigation.status)
                    }
                    Tab("Senses", systemImage: "eye", value: ContentTab.senses) {
                        SenseBrowser(groups: library.senses, selection: $navigation.sense)
                    }
                    Tab("Skills", systemImage: "dice", value: ContentTab.skills) {
                        SkillBrowser(groups: library.skills, selection: $navigation.skill)
                    }
                }
                Tab("Spells", systemImage: "wand.and.stars", value: .spells) {
                    SpellBrowser(groups: library.spells, selection: $navigation.spell)
                }
                Tab("Tables", systemImage: "tablecells", value: .tables) {
                    TableBrowser(groups: library.tables, selection: $navigation.table)
                }
            }
            // A tab bar with this many tabs is hidden unless the window is wide.
            .tabViewStyle(.sidebarAdaptable)
        }
    }

    /// Reads a directory, showing an alert if it can't be read.
    /// - Parameter directory: 5etools source directory.
    private func load(from directory: URL) {
        Task {
            do {
                try await library.load(from: directory)
            } catch {
                self.error = error as? LoadError
            }
        }
    }

    /// Whether the alert for ``error`` is shown.
    private var isShowingError: Binding<Bool> {
        Binding {
            error != nil
        } set: { isShowing in
            if !isShowing {
                error = nil
            }
        }
    }
}

#Preview {
    ContentView()
}
