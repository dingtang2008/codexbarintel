import Foundation

/// Lightweight wrapper around `String(localized:bundle:)` so call sites stay terse.
///
/// English source text is used as the lookup key. Translations live in
/// `Resources/Localizable.xcstrings`. When a locale has no entry for a key,
/// SwiftPM falls back to the default localization declared in `Package.swift`
/// (currently `en`), so untranslated keys render as their English source.
enum L10n {
    static func tr(_ key: String.LocalizationValue) -> String {
        String(localized: key, bundle: .module)
    }
}

/// Shorthand used at call sites (e.g. `L("Refresh Now")`).
func L(_ key: String.LocalizationValue) -> String {
    L10n.tr(key)
}
