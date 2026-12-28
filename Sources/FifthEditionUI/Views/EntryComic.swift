//
//  EntryComic.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

/// View displaying the speeches of a comic, each beside a picture of the speaker.
///
/// The picture is on the left or right of the speech, as its style says, and is displayed by the view that
/// ``SwiftUICore/View/entryImage(content:)`` provides. Without one only the speeches are displayed.
struct EntryComic: View {
    /// Speeches to display.
    private let speeches: [ComicSpeech]

    /// Creates a view displaying the speeches of a comic.
    /// - Parameter entries: Entries of the comic.
    init(_ entries: [Entry]) {
        speeches = ComicSpeech.speeches(in: entries)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ForEach(speeches.indices, id: \.self) { index in
                let speech = speeches[index]

                HStack(alignment: .top, spacing: 12) {
                    if let speaker = speech.speaker, speaker.speakerEdge == .leading {
                        EntryImage(speaker)
                    }

                    EntryView(speech.entries)
                        .frame(maxWidth: .infinity, alignment: .leading)

                    if let speaker = speech.speaker, speaker.speakerEdge == .trailing {
                        EntryImage(speaker)
                    }
                }
            }
        }
    }
}

#Preview {
    ScrollView {
        EntryComic([
            "Text before the first speaker is as wide as the comic.",
            .image(.init(
                href: .path("left.webp"),
                credit: "Not displayed",
                width: 119,
                height: 143,
                style: .comicSpeakerLeft,
            )),
            .string("{@comic Calculate probabilities all you want, but don't get caught up in it, because the minute "
                + "you do, those dice are gonna punish you.}"),
            "{@comic A second paragraph of the same speech.}",
            .image(.init(href: .path("right.webp"), width: 419, height: 218, style: .comicSpeakerRight)),
            "{@comic A large picture is made smaller, so that there is room for the speech.}",
        ])
    }
    .entryImage { _ in
        LinearGradient(colors: [.indigo, .orange], startPoint: .top, endPoint: .bottom)
    }
    .textSelection(.enabled)
    .tint(.legacyStatBlock)
    .frame(width: 400, height: 500)
    .padding()
}
