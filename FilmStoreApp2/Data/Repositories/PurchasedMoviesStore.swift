import Foundation

class PurchasedMoviesStore: ObservableObject {
    static let shared = PurchasedMoviesStore()
    
    @Published var purchasedMovies: [Movie] = []
    
    private init() {}
    
    func addPurchasedMovies(_ movies: [Movie]) {
        for movie in movies {
            if !purchasedMovies.contains(where: { $0.id == movie.id }) {
                purchasedMovies.append(movie)
            }
        }
    }
    
    func removePurchasedMovie(_ movie: Movie) {
        purchasedMovies.removeAll { $0.id == movie.id }
    }
    
    func isPurchased(_ movie: Movie) -> Bool {
        return purchasedMovies.contains { $0.id == movie.id }
    }
    
    func clearAll() {
        purchasedMovies.removeAll()
    }
}
