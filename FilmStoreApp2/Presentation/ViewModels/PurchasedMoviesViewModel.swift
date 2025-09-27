import Foundation

// MARK: - Satın Alınan Filmler Görünüm Modeli
@MainActor
final class PurchasedMoviesViewModel: ObservableObject {
    // MARK: - Yayınlanan Özellikler
    @Published var purchasedMovies: [Movie] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    // MARK: - Özel Özellikler
    private let purchasedStore = PurchasedMoviesStore.shared
    private let repo: MovieRepository
    let currentUser: String
    
    // MARK: - Başlatma
    init(repo: MovieRepository = MovieRepository(), user: String = "pelin_aybar") {
        self.repo = repo
        self.currentUser = user
        
        // PurchasedMoviesStore'dan güncellemeleri dinle
        self.purchasedMovies = purchasedStore.purchasedMovies
    }
    
    // MARK: - Veri Yükleme
    
    /// Deposundan satın alınan filmleri yükle
    func loadPurchasedMovies() async {
        isLoading = true
        errorMessage = nil
        
        // PurchasedMoviesStore'dan güncel veriyi al
        self.purchasedMovies = purchasedStore.purchasedMovies
        
        isLoading = false
    }
}