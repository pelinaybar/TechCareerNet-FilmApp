import Foundation

@MainActor
final class RecentStore: ObservableObject {
    static let shared = RecentStore()
    private init() { load() }

    @Published private(set) var items: [Movie] = []

    private let key = "recent_movies_v1"
    private let maxCount = 12

    func add(_ movie: Movie) {
        // Remove duplicates, then prepend
        items.removeAll { $0.id == movie.id }
        items.insert(movie, at: 0)
        if items.count > maxCount { items = Array(items.prefix(maxCount)) }
        save()
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: key) else { return }
        if let decoded = try? JSONDecoder().decode([Movie].self, from: data) {
            items = decoded
        }
    }

    private func save() {
        if let data = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
}


