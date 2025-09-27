import Foundation

// MARK: - Sepet Görünüm Modeli
@MainActor
final class CartViewModel: ObservableObject {
    // MARK: - Yayınlanan Özellikler
    @Published var items: [CartItem] = []
    @Published var grouped: [CartGroup] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var selectedGroupIds: Set<String> = []
    
    // MARK: - Hesaplanan Özellikler
    var totalPrice: Int {
        grouped.filter { selectedGroupIds.contains($0.id) }
               .reduce(0) { total, group in
                   total + (group.price * group.totalAmount)
               }
    }

    // MARK: - Özel Özellikler
    private let cartService: CartService
    private let selectionManager: CartSelectionManager
    private let paymentManager: CartPaymentManager
    let currentUser: String

    // MARK: - Başlatma
    init(repo: MovieRepository = MovieRepository(), user: String) {
        self.currentUser = user
        self.cartService = CartService(repo: repo, user: user)
        self.selectionManager = CartSelectionManager()
        self.paymentManager = CartPaymentManager(repo: repo, user: user)
        
        // Bind services to view model
        self.bindServices()
    }
    
    // MARK: - Service Binding
    private func bindServices() {
        // Bind cart service properties
        cartService.$items
            .assign(to: &$items)
        cartService.$grouped
            .assign(to: &$grouped)
        cartService.$isLoading
            .assign(to: &$isLoading)
        cartService.$errorMessage
            .assign(to: &$errorMessage)
        
        // Bind selection manager properties
        selectionManager.$selectedGroupIds
            .assign(to: &$selectedGroupIds)
    }

    // MARK: - Veri Yükleme
    
    /// Deposundan sepet öğelerini yükle
    func load() async {
        await cartService.load()
        selectionManager.filterSelectedIds(with: grouped)
    }

    // MARK: - Sepet İşlemleri
    
    /// Sepete film ekle
    func addToCart(movie: Movie) async {
        await cartService.addToCart(movie: movie)
    }
    
    /// Sepetten film kaldır
    func removeFromCart(movie: Movie) async {
        await cartService.removeFromCart(movie: movie)
    }

    // MARK: - Seçim Yönetimi
    
    /// Bir grup için seçimi değiştir
    func toggleSelection(for groupId: String) {
        selectionManager.toggleSelection(for: groupId)
    }
    
    /// Tüm grupları seç
    func selectAll() {
        selectionManager.selectAll(groups: grouped)
    }
    
    /// Tüm seçimleri temizle
    func clearSelection() {
        selectionManager.clearSelection()
    }
    
    // MARK: - Adet Yönetimi
    
    /// Bir grup için adet artır
    func increaseQuantity(for groupId: String) async {
        await cartService.increaseQuantity(for: groupId)
    }
    
    /// Bir grup için adet azalt
    func decreaseQuantity(for groupId: String) async {
        await cartService.decreaseQuantity(for: groupId)
    }

    // MARK: - Ödeme İşleme
    
    /// Seçili öğeler için ödeme işle
    func processPayment() async {
        guard !selectedGroupIds.isEmpty else { return }
        
        let selectedGroups = grouped.filter { selectedGroupIds.contains($0.id) }
        
        do {
            try await paymentManager.processPayment(selectedGroups: selectedGroups)
            await load()
            clearSelection()
        } catch {
            self.errorMessage = "Ödeme işlemi sırasında hata oluştu: \(error)"
        }
    }
    
    /// Seçili öğeleri sepetten kaldır
    func removeSelectedItems() async {
        guard !selectedGroupIds.isEmpty else { return }
        
        let selectedGroups = grouped.filter { selectedGroupIds.contains($0.id) }
        
        do {
            try await paymentManager.removeSelectedItems(selectedGroups: selectedGroups)
            await load()
            clearSelection()
        } catch {
            self.errorMessage = "Seçili öğeler kaldırılırken hata oluştu: \(error)"
        }
    }
}