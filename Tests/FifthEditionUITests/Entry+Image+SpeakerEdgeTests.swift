//
//  Entry+Image+SpeakerEdgeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI
import Testing
@testable import FifthEditionUI

struct EntryImageSpeakerEdgeTests {
    @Test(arguments: zip(
        [Entry.Image.Style.comicSpeakerLeft, .comicSpeakerRight, .deitySymbol, nil],
        [HorizontalEdge.leading, .trailing, nil, nil],
    ))
    func `Speaker is beside the edge its style says`(style: Entry.Image.Style?, expected: HorizontalEdge?) {
        let image = Entry.Image(href: .path("book/speaker.webp"), style: style)
        #expect(image.speakerEdge == expected)
    }
}
