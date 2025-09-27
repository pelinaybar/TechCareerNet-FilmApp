import Foundation

// MARK: - Film Deposu Uygulaması
final class MovieRepository {
    // MARK: - Özellikler
    private let apiClient: APIClient
    
    // MARK: - Başlatma
    init(apiClient: APIClient = APIClient.shared) {
        self.apiClient = apiClient
    }
    
    // MARK: - Film İşlemleri
    
    /// API'den tüm filmleri getir
    func fetchMovies() async throws -> [Movie] {
        return try await apiClient.getAllMovies()
    }
    
    /// Kullanıcının sepetine film ekle
    func addToCart(movie: Movie, user: String) async throws {
        try await apiClient.insertMovieToCart(movie: movie, orderAmount: 1, userName: user)
    }
    
    /// Kullanıcının sepet öğelerini Movie nesneleri olarak getir
    func getCart(user: String) async throws -> [Movie] {
        let cartItems = try await apiClient.getCart(userName: user)
        return cartItems.map { cartItem in
            Movie(
                id: cartItem.cartId,
                name: cartItem.name,
                image: cartItem.image ?? "",
                price: cartItem.price,
                category: cartItem.category ?? "",
                rating: Double(cartItem.rating ?? 0),
                year: cartItem.year ?? 0,
                director: cartItem.director ?? "",
                description: cartItem.description ?? ""
            )
        }
    }
    
    /// Kullanıcının sepetinden film kaldır
    func removeFromCart(movie: Movie, user: String) async throws {
        // Movie ID'yi cartId olarak kullanıyoruz
        guard let cartId = Int(movie.id) else {
            throw NSError(domain: "InvalidCartId", code: 400, userInfo: [NSLocalizedDescriptionKey: "Invalid cart ID"])
        }
        try await apiClient.deleteFromCart(cartId: cartId, userName: user)
    }
}