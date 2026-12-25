//
//  KeyedDecodingContainer+CopiesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct KeyedDecodingContainerCopiesTests {
    /// Content with little more than its text, to copy.
    struct Note: VersionDecodable {
        enum CodingKeys: String, CaseIterable, CodingKey {
            case name
            case source
            case page
            case author
            case otherSources
            case entries
            case hasFluff
            case versions = "_versions"
        }

        typealias PreservableProperty = PrintingProperty

        /// Template that adds an entry to a note.
        struct Template: Equatable, Hashable {
            var entry: Entry
        }

        static let entity = Entity(rawValue: "note")

        var name: String
        var source: String
        var page: Page?
        var srd: Reference?
        var srd52: Reference?
        var basicRules: Reference?
        var basicRules2024: Reference?
        var reprintedAs: Set<Reprint> = []
        var author: String?
        var otherSources: Set<Citation> = []
        var entries: [Entry] = []
        var hasFluff: Bool = false
        var copyOf: UID?
        var versions: [UID] = []
        var versionOf: UID?

        init(
            name: String,
            source: String,
            page: Page? = nil,
            author: String? = nil,
            entries: [Entry],
            copyOf: UID? = nil,
        ) {
            self.name = name
            self.source = source
            self.page = page
            self.author = author
            self.entries = entries
            self.copyOf = copyOf
        }

        init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            name = try container.decode(String.self, forKey: .name)
            source = try container.decode(String.self, forKey: .source)
            page = try container.decodeIfPresent(Page.self, forKey: .page)
            author = try container.decodeIfPresent(String.self, forKey: .author)
            otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
            entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
            hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
            versions = try VersionElement.elements(from: decoder).map { try $0.uid(in: source) }
        }

        mutating func apply(_ template: Template) throws(CopyError) {
            try entries.apply(ListChange.append([template.entry]))
        }

        mutating func change(_ change: TextChange) throws(CopyError) {
            entries = try entries.applying(each: change)
        }

        mutating func change(_ key: CodingKeys, from container: KeyedDecodingContainer<CodingKeys>) throws {
            guard case .entries = key else { throw container.unsupportedChange(forKey: key) }
            let changes: [ListChange<Entry>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try entries.apply(change)
            }
        }

        mutating func inherit(_ key: CodingKeys, from parent: Self) {
            switch key {
            case .name, .source: break
            case .page: page = parent.page
            case .author: author = parent.author
            case .otherSources: otherSources = parent.otherSources
            case .entries: entries = parent.entries
            case .hasFluff: hasFluff = parent.hasFluff
            case .versions: versions = parent.versions
            }
        }

        mutating func removeSource(_ source: String) {
            otherSources = otherSources.filter { $0.source != source }
        }
    }

    /// Notes of a file.
    struct Notes: Decodable, DecodableWithConfiguration {
        enum CodingKeys: String, CodingKey {
            case note
        }

        var note: [Note]

        init(from decoder: any Decoder) throws {
            note = try decoder.container(keyedBy: CodingKeys.self)
                .decodeCopies(Note.self, forKey: .note, configuration: nil)
        }

        init(from decoder: any Decoder, configuration: CopyDecodingConfiguration<Note>) throws {
            note = try decoder.container(keyedBy: CodingKeys.self)
                .decodeCopies(Note.self, forKey: .note, configuration: configuration)
        }
    }

    /// Decodes the notes of a file.
    /// - Parameters:
    ///   - json: JSON of the notes, separated by commas.
    ///   - parents: Notes from other files, or `nil` to decode without a configuration.
    ///   - templates: Templates that copies may apply, by identity.
    /// - Returns: The decoded notes.
    /// - Throws: Any error from decoding.
    static func decode(_ json: String, parents: [Note]? = nil, templates: [UID: Note.Template] = [:]) throws -> [Note] {
        let data = Data(#"{"note": [\#(json)]}"#.utf8)
        guard let parents else { return try JSONDecoder().decode(Notes.self, from: data).note }
        return try JSONDecoder().decode(
            Notes.self,
            from: data,
            configuration: CopyDecodingConfiguration(
                Dictionary(uniqueKeysWithValues: parents.map { ($0.uid, $0) }),
                templates: templates,
            ),
        ).note
    }

    static let parent = Note(name: "First", source: "HB", page: 4, author: "Volo", entries: ["One.", "Two."])

    static let parentJson = #"""
    {"name": "First", "source": "HB", "page": 4, "author": "Volo", "entries": ["One.", "Two."]}
    """#

    @Test
    func `Copy takes what it leaves out from its parent`() throws {
        let notes = try Self.decode(#"""
        {"name": "Second", "source": "HB", "_copy": {"name": "First", "source": "HB"}}, \#(Self.parentJson)
        """#)
        #expect(notes == [
            Note(name: "Second", source: "HB", author: "Volo", entries: ["One.", "Two."], copyOf: Self.parent.uid),
            Self.parent,
        ])
    }

    @Test
    func `Copy takes the page of its parent when it preserves it`() throws {
        let notes = try Self.decode(#"""
        \#(Self.parentJson),
        {"name": "Second", "source": "HB", "_copy": {"name": "First", "source": "HB", "_preserve": {"page": true}}}
        """#)
        #expect(notes[1].page == 4)
    }

    @Test
    func `Copy keeps what it states`() throws {
        let notes = try Self.decode(#"""
        \#(Self.parentJson),
        {"name": "Second", "source": "HB", "author": "Elminster", "_copy": {"name": "First", "source": "HB"}}
        """#)
        #expect(notes[1].author == "Elminster")
    }

    @Test
    func `Copy makes changes and removes properties`() throws {
        let notes = try Self.decode(#"""
        \#(Self.parentJson),
        {
            "name": "Second",
            "source": "HB",
            "_copy": {
                "name": "First",
                "source": "HB",
                "_mod": {"author": "remove", "entries": {"mode": "appendArr", "items": "Three."}}
            }
        }
        """#)
        #expect(notes[1] == Note(
            name: "Second",
            source: "HB",
            entries: ["One.", "Two.", "Three."],
            copyOf: Self.parent.uid,
        ))
    }

    @Test
    func `Copy of a copy`() throws {
        let notes = try Self.decode(#"""
        {"name": "Third", "source": "HB", "_copy": {"name": "Second", "source": "HB"}},
        {"name": "Second", "source": "HB", "entries": ["Two."], "_copy": {"name": "First", "source": "HB"}},
        \#(Self.parentJson)
        """#)
        #expect(notes[0].author == "Volo")
        #expect(notes[0].entries == ["Two."])
        #expect(notes[0].copyOf == UID("Second", source: "HB"))
    }

    @Test
    func `Copy finds its parent in the configuration`() throws {
        let json = #"{"name": "Second", "source": "HB", "_copy": {"name": "First", "source": "HB"}}"#
        #expect(try Self.decode(json, parents: [Self.parent]).map(\.author) == ["Volo"])
    }

    @Test
    func `Copy without its parent is left out`() throws {
        let json = #"{"name": "Second", "source": "HB", "_copy": {"name": "First", "source": "HB"}}"#
        #expect(try Self.decode(json).isEmpty)
        #expect(throws: UnresolvedCopiesError([Self.parent.uid])) {
            try Self.decode(json, parents: [])
        }
    }

    static let templateJson = #"""
    {
        "name": "Second",
        "source": "HB",
        "_copy": {
            "name": "First",
            "source": "HB",
            "_mod": {"entries": {"mode": "appendArr", "items": "Three."}},
            "_templates": [{"name": "Signed", "source": "HB"}]
        }
    }
    """#

    @Test
    func `Copy applies templates after its changes`() throws {
        let notes = try Self.decode(
            Self.templateJson,
            parents: [Self.parent],
            templates: [UID("Signed", source: "HB"): Note.Template(entry: "Yours, Volo.")],
        )
        #expect(notes.map(\.entries) == [["One.", "Two.", "Three.", "Yours, Volo."]])
    }

    @Test
    func `Copy without its template is left out`() throws {
        let json = "\(Self.parentJson), \(Self.templateJson)"
        #expect(try Self.decode(json) == [Self.parent])
        #expect(throws: UnresolvedCopiesError(templates: [UID("Signed", source: "HB")])) {
            try Self.decode(json, parents: [])
        }
    }

    @Test(arguments: [
        // Copies itself.
        #"{"name": "Second", "source": "HB", "_copy": {"name": "Second", "source": "HB"}}"#,
        // Changes a property that notes don't have.
        #"""
        {"name": "Second", "source": "HB", "_copy": {"name": "First", "source": "HB", "_mod": {"mood": "remove"}}}
        """#,
        // Changes a property that only decodes.
        #"""
        {"name": "Second", "source": "HB", "_copy": {"name": "First", "source": "HB", "_mod": {"page": {"mode": "x"}}}}
        """#,
        // Removes an entry that the parent doesn't have.
        #"""
        {"name": "Second", "source": "HB", "_copy": {"name": "First", "source": "HB", "_mod": {
            "entries": {"mode": "removeArr", "names": "Missing"}
        }}}
        """#,
    ])
    func `Invalid copies throw`(json: String) {
        #expect(throws: DecodingError.self) {
            try Self.decode("\(Self.parentJson), \(json)")
        }
    }
}
