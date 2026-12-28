//
//  EntryImageSizeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import CoreGraphics
import FifthEdition
import Testing
@testable import FifthEditionUI

struct EntryImageSizeTests {
    /// Link to an image, which makes no difference to its size.
    static let href = MediaHref.path("adventure/map.webp")

    /// Space with no limits.
    static let unlimited = CGSize(width: CGFloat.infinity, height: .infinity)

    @Test
    func `Picture that fits has its actual size`() {
        let size = EntryImageSize(.init(href: Self.href, width: 300, height: 200))
        #expect(size.size(within: CGSize(width: 400, height: 400)) == CGSize(width: 300, height: 200))
        #expect(size.size(within: Self.unlimited) == CGSize(width: 300, height: 200))
    }

    @Test
    func `Wide picture is as wide as its space`() {
        let size = EntryImageSize(.init(href: Self.href, width: 1200, height: 600))
        #expect(size.size(within: CGSize(width: 400, height: 400)) == CGSize(width: 400, height: 200))
    }

    @Test
    func `Tall picture is as tall as its space`() {
        let size = EntryImageSize(.init(href: Self.href, width: 600, height: 1200))
        #expect(size.size(within: CGSize(width: 400, height: 400)) == CGSize(width: 200, height: 400))
    }

    @Test
    func `Maximum width makes picture smaller in proportion`() {
        let size = EntryImageSize(.init(href: Self.href, width: 1200, height: 600, maxWidth: 200))
        #expect(size.size(within: CGSize(width: 400, height: 400)) == CGSize(width: 200, height: 100))
    }

    @Test
    func `Maximum height makes picture smaller in proportion`() {
        let size = EntryImageSize(.init(
            href: Self.href,
            width: 1200,
            height: 600,
            maxHeight: 100,
            maxHeightUnits: .pixels,
        ))
        #expect(size.size(within: CGSize(width: 400, height: 400)) == CGSize(width: 200, height: 100))
    }

    @Test
    func `Maximum in units other than pixels is ignored`() {
        let size = EntryImageSize(.init(
            href: Self.href,
            width: 1200,
            height: 600,
            maxWidth: 50,
            maxHeight: 50,
            maxWidthUnits: .percent,
            maxHeightUnits: .viewportHeight,
        ))
        #expect(size.size(within: CGSize(width: 400, height: 400)) == CGSize(width: 400, height: 200))
    }

    @Test
    func `Picture without a size depends on the picture`() {
        let size = EntryImageSize(.init(href: Self.href, maxWidth: 200))
        #expect(size.size(within: CGSize(width: 400, height: 400)) == nil)
        #expect(size.limit(within: CGSize(width: 400, height: 400)) == CGSize(width: 200, height: 400))
    }

    @Test
    func `Picture with only a width is no wider`() {
        let size = EntryImageSize(.init(href: Self.href, width: 300))
        #expect(size.size(within: CGSize(width: 400, height: 400)) == nil)
        #expect(size.limit(within: CGSize(width: 400, height: 400)) == CGSize(width: 300, height: 400))
    }

    @Test
    func `Picture with a size of zero depends on the picture`() {
        let size = EntryImageSize(.init(href: Self.href, width: 0, height: 0))
        #expect(size.size(within: CGSize(width: 400, height: 400)) == nil)
        #expect(size.limit(within: CGSize(width: 400, height: 400)) == CGSize(width: 400, height: 400))
    }

    @Test
    func `Symbols of deities have the same size`() {
        let sized = EntryImageSize(.init(href: Self.href, width: 1200, height: 600, style: .deitySymbol))
        let unsized = EntryImageSize(.init(href: Self.href, style: .deitySymbol))
        #expect(sized.size(within: CGSize(width: 400, height: 400)) == CGSize(width: 120, height: 120))
        #expect(unsized.size(within: CGSize(width: 400, height: 400)) == CGSize(width: 120, height: 120))
    }

    @Test
    func `Speaker of a comic is never wide`() {
        let size = EntryImageSize(.init(href: Self.href, width: 320, height: 400, style: .comicSpeakerLeft))
        #expect(size.size(within: Self.unlimited) == CGSize(width: 160, height: 200))
        #expect(size.size(within: CGSize(width: 80, height: 400)) == CGSize(width: 80, height: 100))
    }
}
