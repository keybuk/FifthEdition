//
//  CreatureSection.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import FifthEdition
import SwiftUI

/// View displaying a section of a Creature's stat block.
///
/// The section has a heading in the active ``tint(_:)`` color with a rule beneath it, and then its entries. A section
/// that has no entries is not displayed.
struct CreatureSection: View {
    /// Title of the section.
    private let title: LocalizedStringKey

    /// Note shown alongside the title.
    private let note: String?

    /// Entries displayed before those of the section.
    private let header: [Entry]

    /// Entries of the section.
    private let entries: [Entry]

    /// Whether the entries are displayed as the items of a hanging list.
    private let isHangingList: Bool

    /// Creates a view displaying a section of a stat block.
    /// - Parameters:
    ///   - title: Title of the section.
    ///   - note: Note shown alongside the title.
    ///   - header: Entries displayed before those of the section.
    ///   - entries: Entries of the section, which is not displayed when there are none.
    ///   - isHangingList: Whether the entries are displayed as the items of a hanging list.
    init(_ title: LocalizedStringKey,
         note: String? = nil,
         header: [Entry] = [],
         entries: [Entry],
         isHangingList: Bool = false)
    {
        self.title = title
        self.note = note
        self.header = header
        self.entries = entries
        self.isHangingList = isHangingList
    }

    var body: some View {
        if !entries.isEmpty {
            let titleText = Text(title, bundle: .module)
            let heading = if let note {
                Text("\(titleText) (\(Text(verbatim: note).font(.footnote)))", bundle: .module)
            } else {
                titleText
            }

            heading
                .font(.title3.lowercaseSmallCaps())
                .foregroundStyle(.tint)
                .padding(.top, 8)

            Divider()
                .background(.tint)

            if isHangingList {
                if !header.isEmpty {
                    EntryView(header)
                }

                EntryHangingList(entries)
            } else {
                EntryView(header + entries)
            }
        }
    }
}

#Preview {
    ScrollView {
        VStack(alignment: .leading) {
            CreatureSection(
                "Actions",
                note: String("see below"),
                header: ["A header comes before the actions."],
                entries: [
                    .entries(.init(name: "Multiattack", entries: ["The dragon makes three Rend attacks."])),
                    .entries(.init(name: "Rend", entries: [
                        "{@atkr m} {@hit 14}, reach 10 ft. {@h}13 ({@damage 1d10 + 8}) Slashing damage.",
                    ])),
                ],
            )

            CreatureSection("Legendary Actions", entries: [
                .entries(.init(name: "Pounce", entries: [
                    "The dragon moves up to half its {@variantrule Speed|XPHB}, and it makes one Rend attack.",
                ])),
            ], isHangingList: true)

            CreatureSection("Reactions", entries: [])
        }
        .entryDepth(.inline)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}
