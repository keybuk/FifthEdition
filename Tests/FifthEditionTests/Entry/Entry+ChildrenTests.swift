//
//  Entry+ChildrenTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import Testing

struct EntryChildrenTests {
    @Test
    func `Entries of a block`() {
        #expect(Entry.section(.init(entries: ["One.", .hr])).children == ["One.", .hr])
        #expect(Entry.inset(.init(entries: ["One.", "Two."])).children == ["One.", "Two."])
        #expect(Entry.entries(.init(entries: ["One."], style: .centered)).children == ["One."])
    }

    @Test
    func `Items of a list`() {
        #expect(Entry.list(.init(items: ["One.", "Two."])).children == ["One.", "Two."])
        #expect(Entry.item(.init(name: "Rat", entry: "One.", entries: ["Two."])).children == ["One.", "Two."])
    }

    @Test
    func `Options in the order they are displayed`() {
        let archery: Entry = .entries(.init(name: "Archery", entries: ["You gain a bonus."]))
        let protection: Entry = .entries(.init(name: "Protection", entries: ["You have a shield."]))
        #expect(Entry.options(.init(entries: [protection, archery])).children == [archery, protection])
    }

    @Test
    func `Parts of a table`() {
        let table: Entry = .table(.init(
            intro: ["Intro."],
            outro: ["Outro."],
            rows: [.cells(["1", "Rat"]), .row(.init(row: ["2", "Big Rat"]))],
            footnotes: ["Footnote."],
        ))
        #expect(table.children == ["Intro.", "1", "Rat", "2", "Big Rat", "Footnote.", "Outro."])
    }

    @Test
    func `Images of a gallery`() {
        let gallery: Entry = .gallery(.init(images: [.init(href: .path("a.webp")), .init(href: .path("b.webp"))]))
        #expect(gallery.children == [
            .image(.init(href: .path("a.webp"))),
            .image(.init(href: .path("b.webp"))),
        ])
    }

    @Test
    func `Entries that hold no others`() {
        #expect(Entry.string("One.").children.isEmpty)
        #expect(Entry.hr.children.isEmpty)
        #expect(Entry.image(.init(href: .path("rat.webp"))).children.isEmpty)
        #expect(Entry.statblock(.init(name: "Giant Rat", source: "MM", tag: .creature)).children.isEmpty)
    }
}

struct EntryFlattenedTests {
    @Test
    func `Entry that holds no others`() {
        #expect(Entry.string("One.").flattened == ["One."])
    }

    @Test
    func `Each entry comes before those within it`() {
        let inner: Entry = .inset(.init(name: "A Note", entries: ["Two."]))
        let list: Entry = .list(.init(items: ["Three."]))
        let chapter: Entry = .section(.init(name: "The Cellar", entries: ["One.", inner, list, "Four."]))
        #expect(chapter.flattened == [chapter, "One.", inner, "Two.", list, "Three.", "Four."])
    }

    @Test
    func `Images at any depth`() {
        let chapter: Entry = .section(.init(entries: [
            .image(.init(href: .path("1.webp"), imageType: .map)),
            .entries(.init(entries: [
                .gallery(.init(images: [
                    .init(href: .path("2.webp"), imageType: .map),
                    .init(href: .path("3.webp"), imageType: .mapPlayer),
                ])),
                .table(.init(rows: [.cells(["1", .image(.init(href: .path("4.webp")))])])),
            ])),
            .list(.init(items: [.image(.init(href: .path("5.webp")))])),
        ]))
        let images = chapter.flattened.compactMap { entry -> Entry.Image? in
            if case let .image(image) = entry { image } else { nil }
        }
        #expect(images.map(\.href) == (1...5).map { .path("\($0).webp") })
    }
}
