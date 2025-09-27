import Foundation

// MARK: - Film Detay Görünüm Modeli
@MainActor
final class MovieDetailViewModel: ObservableObject {
    // MARK: - Yayınlanan Özellikler
    @Published var count = 1
    @Published var isAdding = false
    @Published var addedOK: Bool? = nil
    @Published var error: String?

    // MARK: - Özel Özellikler
    private let repo: MovieRepository
    let currentUser: String

    // MARK: - Başlatma
    init(repo: MovieRepository = MovieRepository(), user: String) {
        self.repo = repo
        self.currentUser = user
    }

    // MARK: - Sepet İşlemleri
    
    /// Mevcut sayı ile sepete film ekle
    func add(movie: Movie) async {
        guard count > 0 else { return }
        isAdding = true; error = nil
        do {
            try await repo.addToCart(movie: movie, user: currentUser)
            addedOK = true
        } catch { self.error = "\(error)"; addedOK = false }
        isAdding = false
    }
    
    /// Belirtilen sayı ile sepete film ekle
    func addToCart(movie: Movie, count: Int) async throws {
        try await repo.addToCart(movie: movie, user: currentUser)
    }
}