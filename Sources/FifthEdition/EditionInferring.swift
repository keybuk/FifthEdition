//
//  EditionInferring.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

/// Published content that keeps whether its edition was inferred from its source.
///
/// Which items a ``MagicVariant`` applies to depends on the edition that each of them states, so items need to know
/// when they don't state one.
protocol EditionInferring: EditionStoring {
    /// Whether the edition was inferred from the source, because the content doesn't say which it is for.
    var isEditionInferred: Bool { get set }
}

extension EditionInferring {
    /// Edition of the rules this content belongs to.
    ///
    /// Unless it is set, the edition is inferred. Content that has been reprinted belongs to the
    /// ``Edition/legacy`` rules, and content that has not, including the content that reprints it, to the
    /// ``Edition/modern`` rules. An edition that is set is no longer inferred from the source.
    public var edition: Edition {
        get { _edition ?? (reprintedAs.isEmpty ? .modern : .legacy) }
        set {
            _edition = newValue
            isEditionInferred = false
        }
    }
}
