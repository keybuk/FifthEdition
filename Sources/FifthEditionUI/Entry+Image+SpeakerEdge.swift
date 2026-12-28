//
//  Entry+Image+SpeakerEdge.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

extension Entry.Image {
    /// Edge of a speech that the image is beside, or `nil` when it isn't of a speaker in a comic.
    var speakerEdge: HorizontalEdge? {
        switch style {
        case .comicSpeakerLeft: .leading
        case .comicSpeakerRight: .trailing
        case .deitySymbol, nil: nil
        }
    }
}
