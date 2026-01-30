import Foundation

final class LocalContactsStore {
    private static let key = "localContacts"

    static func load() -> [Contact] {
        let defaults = UserDefaults.standard
        guard let data = defaults.data(forKey: key) else { return [] }
        do {
            return try JSONDecoder().decode([Contact].self, from: data)
        } catch {
            return []
        }
    }

    static func save(_ contacts: [Contact]) {
        let defaults = UserDefaults.standard
        do {
            let data = try JSONEncoder().encode(contacts)
            defaults.set(data, forKey: key)
        } catch {
            // Silently fail; in real app, handle/log error
        }
    }

    static func add(_ contact: Contact) {
        var current = load()
        current.insert(contact, at: 0)
        save(current)
    }
}
