import Foundation

// MARK: - Sepet Servisi
@MainActor
final class CartService: ObservableObject {
    // MARK: - Yayınlanan Özellikler
    @Published var items: [CartItem] = []
    @Published var grouped: [CartGroup] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    // MARK: - Özel Özellikler
    private let repo: MovieRepository
    let currentUser: String

    // MARK: - Başlatma
    init(repo: MovieRepository = MovieRepository(), user: String) {
        self.repo = repo
        self.currentUser = user
    }

    // MARK: - Veri Yükleme
    
    /// Deposundan sepet öğelerini yükle
    func load() async {
        self.isLoading = true
        self.errorMessage = nil
        do {
            let movies = try await repo.getCart(user: currentUser)
            // Movie'leri CartItem'a dönüştür
            self.items = movies.map { movie in
                CartItem(
                    cartId: movie.id,
                    name: movie.name,
                    image: movie.image,
                    price: movie.price,
                    category: movie.category,
                    rating: movie.rating,
                    year: movie.year,
                    director: movie.director,
                    description: movie.description,
                    orderAmount: 1,
                    userName: currentUser
                )
            }
            self.grouped = Self.group(items: self.items)
        } catch let e {
            self.errorMessage = "\(e)"
            self.items = []
            self.grouped = []
        }
        self.isLoading = false
    }

    // MARK: - Sepet İşlemleri
    
    /// Sepete film ekle
    func addToCart(movie: Movie) async {
        do {
            try await repo.addToCart(movie: movie, user: currentUser)
            await load()
        } catch {
            self.errorMessage = "Sepete eklenirken hata oluştu: \(error)"
        }
    }
    
    /// Sepetten film kaldır
    func removeFromCart(movie: Movie) async {
        do {
            try await repo.removeFromCart(movie: movie, user: currentUser)
            await load()
        } catch {
            self.errorMessage = "Sepetten çıkarılırken hata oluştu: \(error)"
        }
    }

    // MARK: - Adet Yönetimi
    
    /// Bir grup için adet artır
    func increaseQuantity(for groupId: String) async {
        guard let groupIndex = grouped.firstIndex(where: { $0.id == groupId }) else { return }
        
        // Yeni bir CartItem ekle (aynı film için)
        if let firstCartId = grouped[groupIndex].cartIds.first {
            let movie = Movie(
                id: firstCartId,
                name: grouped[groupIndex].name,
                image: grouped[groupIndex].image ?? "",
                price: grouped[groupIndex].price,
                category: grouped[groupIndex].category ?? "",
                rating: grouped[groupIndex].rating ?? 0.0,
                year: grouped[groupIndex].year ?? 0,
                director: grouped[groupIndex].director ?? "",
                description: grouped[groupIndex].description ?? ""
            )
            
            do {
                try await repo.addToCart(movie: movie, user: currentUser)
                await load()
            } catch {
                self.errorMessage = "Adet artırılırken hata oluştu: \(error)"
            }
        }
    }
    
    /// Bir grup için adet azalt
    func decreaseQuantity(for groupId: String) async {
        guard let groupIndex = grouped.firstIndex(where: { $0.id == groupId }),
              let firstCartId = grouped[groupIndex].cartIds.first else { return }
        
        let movie = Movie(
            id: firstCartId,
            name: grouped[groupIndex].name,
            image: grouped[groupIndex].image ?? "",
            price: grouped[groupIndex].price,
            category: grouped[groupIndex].category ?? "",
            rating: grouped[groupIndex].rating ?? 0.0,
            year: grouped[groupIndex].year ?? 0,
            director: grouped[groupIndex].director ?? "",
            description: grouped[groupIndex].description ?? ""
        )
        
        do {
            try await repo.removeFromCart(movie: movie, user: currentUser)
            await load()
        } catch {
            self.errorMessage = "Adet azaltılırken hata oluştu: \(error)"
        }
    }

    // MARK: - Yardımcı Metodlar
    
    /// Sepet öğelerini isme göre grupla
    static func group(items: [CartItem]) -> [CartGroup] {
        let grouped = Dictionary(grouping: items) { $0.name }
        return grouped.map { (name, items) in
            let first = items.first!
            return CartGroup(
                name: name,
                image: first.image,
                price: first.price,
                category: first.category,
                rating: first.rating,
                year: first.year,
                director: first.director,
                description: first.description,
                cartIds: items.map { $0.cartId },
                totalAmount: items.count
            )
        }.sorted { $0.name < $1.name }
    }
}
