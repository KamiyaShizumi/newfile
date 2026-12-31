import Foundation

enum L10n {
    static func text(_ key: String, in bundle: Bundle = .main) -> String {
        bundle.localizedString(forKey: key, value: key, table: nil)
    }

    static func format(_ key: String, _ argument: CVarArg, in bundle: Bundle = .main) -> String {
        String(format: text(key, in: bundle), argument)
    }
}
