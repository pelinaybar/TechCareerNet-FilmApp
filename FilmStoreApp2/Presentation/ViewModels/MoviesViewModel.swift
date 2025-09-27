import Foundation

// MARK: - Filmler Görünüm Modeli
@MainActor
final class MoviesViewModel: ObservableObject {
    // MARK: - Yayınlanan Özellikler
    @Published var movies: [Movie] = []
    @Published var trending: [Movie] = []
    @Published var topRated: [Movie] = []
    @Published var categories: [String: [Movie]] = [:]
    @Published var isLoading = false
    @Published var error: String?

    // MARK: - Özel Özellikler
    private let repo: MovieRepository
    
    // MARK: - Başlatma
    init(repo: MovieRepository = MovieRepository()) { 
        self.repo = repo 
    }

    // MARK: - Veri Yükleme
    
    /// Deposundan filmleri yükle ve bölümleri oluştur
    func load() async {
        isLoading = true; error = nil
        do {
            movies = try await repo.fetchMovies()
            buildSections(from: movies)
        }
        catch { self.error = "\(error)"; movies = [] }
        isLoading = false
    }

    // MARK: - Bölüm Oluşturma
    
    /// Tüm filmlerden farklı film bölümleri oluştur
    private func buildSections(from all: [Movie]) {
        // MARK: - Trend Bölümü
        // Trendler: en yeni yıla ve/veya fiyata göre basit sıralama
        trending = all.sorted { lhs, rhs in
            if lhs.year != rhs.year { return lhs.year > rhs.year }
            return lhs.price > rhs.price
        }

        // MARK: - En Yüksek Puanlı Bölüm
        // En Yüksek Puanlı: puan azalan
        topRated = all.sorted { $0.rating > $1.rating }

        // MARK: - Kategoriler Bölümü
        // Kategorilere göre gruplama
        var map: [String: [Movie]] = [:]
        for m in all {
            let raw = m.category.trimmingCharacters(in: .whitespacesAndNewlines)
            let key = raw.isEmpty ? "Genel" : raw
            map[key, default: []].append(m)
        }
        // İçerikleri isimlerine göre istikrarlı sırala
        for (k, v) in map { map[k] = v.sorted { $0.name < $1.name } }
        categories = map
    }
}