//
//  MediaHref+URLTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct MediaHrefURLTests {
    /// Root of an image archive.
    static let baseURL = URL(string: "https://example.com/img/")

    @Test
    func `Path is appended to base URL`() {
        let href = MediaHref.path("adventure/LMoP/map.webp")
        #expect(href.url(relativeTo: Self.baseURL)?.absoluteString
            == "https://example.com/img/adventure/LMoP/map.webp")
    }

    @Test
    func `Path is appended to base URL without trailing slash`() {
        let href = MediaHref.path("adventure/LMoP/map.webp")
        #expect(href.url(relativeTo: URL(string: "https://example.com/img"))?.absoluteString
            == "https://example.com/img/adventure/LMoP/map.webp")
    }

    @Test
    func `Spaces and accents in path are escaped`() {
        let href = MediaHref.path("bestiary/MM/Déjà Vu.webp")
        #expect(href.url(relativeTo: Self.baseURL)?.absoluteString
            == "https://example.com/img/bestiary/MM/D%C3%A9j%C3%A0%20Vu.webp")
    }

    @Test
    func `Characters that end a path are escaped`() {
        let href = MediaHref.path("items/What? #1.webp")
        #expect(href.url(relativeTo: Self.baseURL)?.absoluteString
            == "https://example.com/img/items/What%3F%20%231.webp")
    }

    @Test
    func `Path is appended to URL of directory`() {
        let href = MediaHref.path("bestiary/MM/Animated Armor.webp")
        #expect(href.url(relativeTo: URL(filePath: "/tmp/img", directoryHint: .isDirectory))?
            .path(percentEncoded: false)
            == "/tmp/img/bestiary/MM/Animated Armor.webp")
    }

    @Test
    func `Path without base URL has no URL`() {
        #expect(MediaHref.path("adventure/LMoP/map.webp").url(relativeTo: nil) == nil)
    }

    @Test
    func `External URL ignores base URL`() throws {
        let url = try #require(URL(string: "https://netsplit.com/materialplane/map.webp"))
        #expect(MediaHref.url(url).url(relativeTo: Self.baseURL) == url)
        #expect(MediaHref.url(url).url(relativeTo: nil) == url)
    }
}
