import Foundation

// MARK: - Sepet Ödeme Yöneticisi
@MainActor
final class CartPaymentManager: ObservableObject {
    // MARK: - Özel Özellikler
    private let repo: MovieRepository
    let currentUser: String

    // MARK: - Başlatma
    init(repo: MovieRepository = MovieRepository(), user: String) {
        self.repo = repo
        self.currentUser = user
    }

    // MARK: - Ödeme İşleme
    
    /// Seçili öğeler için ödeme işle
    func processPayment(selectedGroups: [CartGroup]) async throws {
        guard !selectedGroups.isEmpty else { return }
        
        // Her seçili grup için filmleri sepette kaldır
        for group in selectedGroups {
            // Tüm cart ID'lerini sil (adet sayısı kadar)
            for cartId in group.cartIds {
                let movie = Movie(
                    id: cartId,
                    name: group.name,
                    image: group.image ?? "",
                    price: group.price,
                    category: group.category ?? "",
                    rating: group.rating ?? 0.0,
                    year: group.year ?? 0,
                    director: group.director ?? "",
                    description: group.description ?? ""
                )
                try await repo.removeFromCart(movie: movie, user: currentUser)
            }
        }
        
        // Satın alınan filmleri PurchasedMoviesStore'a ekle
        var purchasedMovies: [Movie] = []
        for group in selectedGroups {
            // Her cart ID için bir film ekle
            for cartId in group.cartIds {
                let movie = Movie(
                    id: cartId,
                    name: group.name,
                    image: group.image ?? "",
                    price: group.price,
                    category: group.category ?? "",
                    rating: group.rating ?? 0.0,
                    year: group.year ?? 0,
                    director: group.director ?? "",
                    description: group.description ?? ""
                )
                purchasedMovies.append(movie)
            }
        }
        PurchasedMoviesStore.shared.addPurchasedMovies(purchasedMovies)
    }
    
    /// Seçili öğeleri sepetten kaldır
    func removeSelectedItems(selectedGroups: [CartGroup]) async throws {
        guard !selectedGroups.isEmpty else { return }
        
        for group in selectedGroups {
            // Tüm cart ID'lerini sil (adet sayısı kadar)
            for cartId in group.cartIds {
                let movie = Movie(
                    id: cartId,
                    name: group.name,
                    image: group.image ?? "",
                    price: group.price,
                    category: group.category ?? "",
                    rating: group.rating ?? 0.0,
                    year: group.year ?? 0,
                    director: group.director ?? "",
                    description: group.description ?? ""
                )
                try await repo.removeFromCart(movie: movie, user: currentUser)
            }
        }
    }
}
