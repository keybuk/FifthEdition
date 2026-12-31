//
//  PublishedContentContainer.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

import Foundation

/// Container of content that is decoded with the edition of each source.
///
/// Little of the content says which edition of the rules it is for, so it is given that of its source. Make the
/// ``SourceEditions`` from the books and adventures, and use them to decode any of these containers:
///
/// ```swift
/// func decode<Container: PublishedContentContainer>(_: Container.Type, from data: Data) throws -> Container {
///     try decoder.decode(Container.self, from: data, configuration: editions)
/// }
/// ```
///
/// A container whose content may be a copy of that in another file is a ``CopyableContentContainer`` instead. See
/// <doc:Parsing> for how to load both.
public protocol PublishedContentContainer: ContentContainer, DecodableWithConfiguration
    where DecodingConfiguration == SourceEditions {}
