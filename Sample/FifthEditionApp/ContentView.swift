//
//  ContentView.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import SwiftUI

/// View of a window, displaying the content of a 5etools source directory.
struct ContentView: View {
    /// Bookmark to the directory last read, or `nil` before there is one.
    @AppStorage("directoryBookmark") private var directoryBookmark: Data?

    /// Error reading the directory, or `nil` when there isn't one to show.
    @State private var error: LoadError?

    /// Whether the directory last read has been looked for.
    @State private var hasReopened = false

    /// Whether the Open dialog is shown.
    @State private var isOpening = false

    /// Content being displayed.
    @State private var library = Library()

    /// What the window is displaying.
    @State private var navigation = Navigation()

    /// Opens the popovers of the window one at a time.
    @State private var popovers = PopoverQueue()

    /// Creates a view with no content.
    init() {}

    var body: some View {
        content
            .environment(library)
            .environment(navigation)
            .environment(popovers)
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
            #if os(iOS)
            // Rotating the device can remove the view of the image that was tapped, so it can't present this itself.
            .fullScreenCover(item: $navigation.presentedImage) { presented in
                NavigationStack {
                    ImageDetail(presented.image)
                        .toolbar {
                            ToolbarItem(placement: .confirmationAction) {
                                Button("Done") {
                                    navigation.presentedImage = nil
                                }
                            }
                        }
                }
            }
            #endif
            .onAppear(perform: reopen)
    }

    /// Browser of the content, or what to show before there is any.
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
            ContentBrowser()
        }
    }

    /// Reads the directory last read, if it still exists.
    private func reopen() {
        // A view can appear more than once, and a directory that can't be read shouldn't be tried again.
        guard !hasReopened else { return }
        hasReopened = true

        if let directoryBookmark, let directory = URL(directoryBookmark: directoryBookmark) {
            load(from: directory)
        }
    }

    /// Reads a directory and remembers it for the next launch, showing an alert if it can't be read.
    /// - Parameter directory: 5etools source directory.
    private func load(from directory: URL) {
        Task {
            do {
                try await library.load(from: directory)
                // Without a bookmark the directory has to be chosen again, but its content can still be displayed.
                directoryBookmark = try? directory.directoryBookmark()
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
