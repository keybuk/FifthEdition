//
//  EditionStoring.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

import Foundation

/// Published content that stores the edition it is set to.
///
/// Everywhere outside FifthEdition only needs ``PublishedContent/edition``. Decoding and copying also need to know
/// whether that was set.
protocol EditionStoring: PublishedContent {
    /// Edition that ``PublishedContent/edition`` was set to, or `nil` when it is inferred.
    var _edition: Edition? { get set }
}

extension EditionStoring {
    /// Edition of the rules this content belongs to.
    ///
    /// Unless it is set, the edition is inferred. Content that has been reprinted belongs to the
    /// ``Edition/legacy`` rules, and content that has not, including the content that reprints it, to the
    /// ``Edition/modern`` rules.
    public var edition: Edition {
        get { _edition ?? (reprintedAs.isEmpty ? .modern : .legacy) }
        set { _edition = newValue }
    }
}
