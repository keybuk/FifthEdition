//
//  VersionDecodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct VersionDecodableTests {
    typealias Note = KeyedDecodingContainerCopiesTests.Note

    /// Notes of a file, each followed by its versions.
    struct Notes: Decodable, DecodableWithConfiguration {
        enum CodingKeys: String, CodingKey {
            case note
        }

        var note: [Note]

        init(from decoder: any Decoder) throws {
            var unresolved = UnresolvedCopiesError()
            note = try decoder.container(keyedBy: CodingKeys.self)
                .decodeCopiesAndVersions(Note.self, forKey: .note, configuration: nil, unresolved: &unresolved)
        }

        init(from decoder: any Decoder, configuration: CopyDecodingConfiguration<Note>) throws {
            note = try decoder.container(keyedBy: CodingKeys.self)
                .decodeCopiesAndVersions(Note.self, forKey: .note, configuration: configuration)
        }
    }

    /// Decodes the notes of a file, with their versions.
    /// - Parameters:
    ///   - json: JSON of the notes, separated by commas.
    ///   - templates: Templates that versions may apply, or `nil` to decode without a configuration.
    /// - Returns: The decoded notes, each followed by its versions.
    /// - Throws: Any error from decoding.
    static func decode(_ json: String, templates: [UID: Note.Template]? = nil) throws -> [Note] {
        let data = Data(#"{"note": [\#(json)]}"#.utf8)
        guard let templates else { return try JSONDecoder().decode(Notes.self, from: data).note }
        return try JSONDecoder().decode(
            Notes.self,
            from: data,
            configuration: CopyDecodingConfiguration(templates: templates, editions: [:]),
        ).note
    }

    /// Returns the JSON of a note with versions.
    /// - Parameter versions: JSON of the versions, separated by commas.
    /// - Returns: JSON of the note.
    static func json(versions: String) -> String {
        #"""
        {
            "name": "First",
            "source": "HB",
            "page": 4,
            "author": "Volo",
            "otherSources": [{"source": "MM"}, {"source": "XGE"}],
            "entries": ["One.", "Two."],
            "hasFluff": true,
            "_versions": [\#(versions)]
        }
        """#
    }

    @Test
    func `Version follows its content and takes what it leaves out`() throws {
        let notes = try Self.decode(Self.json(versions: #"{"name": "First; Signed", "source": "HB"}"#))
        #expect(notes.map(\.name) == ["First", "First; Signed"])
        #expect(notes[0].versions == [UID("First; Signed", source: "HB")])
        #expect(notes[0].versionOf == nil)
        #expect(notes[1].versions.isEmpty)
        #expect(notes[1].versionOf == UID("First", source: "HB"))
        #expect(notes[1].page == 4)
        #expect(notes[1].author == "Volo")
        #expect(notes[1].entries == ["One.", "Two."])
        #expect(notes[1].hasFluff)
    }

    @Test
    func `Version has the source of its content unless it states one`() throws {
        let notes = try Self.decode(Self.json(versions: #"""
        {"name": "First; Signed"},
        {"_abstract": {"name": "First ({{mood}})"}, "_implementations": [{"_variables": {"mood": "Haste"}}]}
        """#))
        #expect(notes.map(\.source) == ["HB", "HB", "HB"])
        #expect(notes[0].versions == [UID("First; Signed", source: "HB"), UID("First (Haste)", source: "HB")])
    }

    @Test
    func `Version isn't also from its own source`() throws {
        let notes = try Self.decode(Self.json(versions: #"{"name": "First; Signed", "source": "XGE"}"#))
        #expect(notes[1].otherSources == ["MM"])
    }

    @Test
    func `Version states a value or none`() throws {
        let notes = try Self.decode(Self.json(versions: #"""
        {"name": "First; Signed", "source": "HB", "author": "Elminster"},
        {"name": "First; Unsigned", "source": "HB", "author": null}
        """#))
        #expect(notes.map(\.author) == ["Volo", "Elminster", nil])
    }

    @Test
    func `Version takes only the printed properties it preserves`() throws {
        let notes = try Self.decode(Self.json(versions: #"""
        {"name": "First; Signed", "source": "HB", "_preserve": {"otherSources": true}}
        """#))
        #expect(notes[1].page == nil)
        #expect(notes[1].otherSources == ["MM", "XGE"])
        #expect(notes[1].author == "Volo")
        #expect(notes[1].hasFluff)
    }

    @Test
    func `Version makes its changes`() throws {
        let notes = try Self.decode(Self.json(versions: #"""
        {"name": "First; Signed", "source": "HB", "_mod": {"entries": {"mode": "appendArr", "items": "Three."}}}
        """#))
        #expect(notes[1].entries == ["One.", "Two.", "Three."])
    }

    @Test
    func `Abstract version makes a version for each implementation`() throws {
        let notes = try Self.decode(Self.json(versions: #"""
        {
            "_abstract": {
                "name": "First ({{mood}})",
                "source": "HB",
                "_mod": {"entries": {"mode": "appendArr", "items": "Yours in {{mood}}."}}
            },
            "_implementations": [
                {"_variables": {"mood": "Haste"}},
                {"_variables": {"mood": "Sorrow"}, "author": "Elminster"}
            ]
        }
        """#))
        #expect(notes.map(\.name) == ["First", "First (Haste)", "First (Sorrow)"])
        #expect(notes[1].entries.last == "Yours in Haste.")
        #expect(notes[2].entries.last == "Yours in Sorrow.")
        #expect(notes.map(\.author) == ["Volo", "Volo", "Elminster"])
    }

    @Test
    func `Copy has versions but not those of its parent`() throws {
        let notes = try Self.decode(#"""
        \#(Self.json(versions: #"{"name": "First; Signed", "source": "HB"}"#)),
        {
            "name": "Second",
            "source": "HB",
            "_copy": {"name": "First", "source": "HB"},
            "_versions": [{"name": "Second; Signed", "source": "HB"}]
        }
        """#)
        #expect(notes.map(\.name) == ["First", "First; Signed", "Second", "Second; Signed"])
        #expect(notes[3].author == "Volo")
        #expect(notes[3].copyOf == nil)
        #expect(notes[3].versionOf == UID("Second", source: "HB"))
    }

    @Test
    func `Version applies templates`() throws {
        let json = Self.json(versions: #"""
        {"name": "First; Signed", "source": "HB", "_templates": [{"name": "Signed", "source": "HB"}]}
        """#)
        let uid = UID("Signed", source: "HB")
        #expect(try Self.decode(json, templates: [uid: Note.Template(entry: "Yours, Volo.")])[1].entries
            == ["One.", "Two.", "Yours, Volo."])
        #expect(try Self.decode(json).map(\.name) == ["First"])
        #expect(throws: UnresolvedCopiesError(templates: [uid])) {
            try Self.decode(json, templates: [:])
        }
    }

    @Test
    func `Version that can't make a change throws`() {
        #expect(throws: DecodingError.self) {
            try Self.decode(Self.json(versions: #"""
            {"name": "First; Signed", "source": "HB", "_mod": {"entries": {"mode": "removeArr", "names": "Missing"}}}
            """#))
        }
    }
}
