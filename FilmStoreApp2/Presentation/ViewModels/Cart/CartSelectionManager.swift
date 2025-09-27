import Foundation

// MARK: - Sepet Seçim Yöneticisi
@MainActor
final class CartSelectionManager: ObservableObject {
    // MARK: - Yayınlanan Özellikler
    @Published var selectedGroupIds: Set<String> = []
    
    // MARK: - Seçim Yönetimi
    
    /// Bir grup için seçimi değiştir
    func toggleSelection(for groupId: String) {
        if selectedGroupIds.contains(groupId) {
            selectedGroupIds.remove(groupId)
        } else {
            selectedGroupIds.insert(groupId)
        }
        objectWillChange.send()
    }
    
    /// Tüm grupları seç
    func selectAll(groups: [CartGroup]) {
        selectedGroupIds = Set(groups.map { $0.id })
        objectWillChange.send()
    }
    
    /// Tüm seçimleri temizle
    func clearSelection() {
        selectedGroupIds = Set<String>()
        objectWillChange.send()
    }
    
    /// Seçili grup kimliklerini mevcut listeye göre filtrele
    func filterSelectedIds(with groups: [CartGroup]) {
        selectedGroupIds = selectedGroupIds.intersection(Set(groups.map { $0.id }))
    }
}
