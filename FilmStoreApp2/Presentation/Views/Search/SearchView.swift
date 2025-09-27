import SwiftUI

// MARK: - Arama Görünümü
struct SearchView: View {
    // MARK: - Durum Özellikleri
    @State private var query: String = ""
    @State private var allMovies: [Movie] = []
    @State private var filteredMovies: [Movie] = []
    @State private var selectedCategory: String = "All"
    @State private var categories: [String] = ["All"]
    @State private var isLoading = false
    @State private var error: String?
    @State private var debouncedTask: Task<Void, Never>? = nil
    @FocusState private var isFocused: Bool

    // MARK: - Özel Özellikler
    private let repo: MovieRepository = MovieRepository()

    // MARK: - Ana Görünüm
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(spacing: 0) {
                SearchHeader(query: $query, isFocused: $isFocused)
                    .onChange(of: query) { _, newValue in
                        debouncedSearch(newValue)
                    }
                
                SearchCategoryFilter(
                    categories: categories,
                    selectedCategory: $selectedCategory,
                    onCategorySelected: filterMovies
                )
                
                SearchResults(
                    isLoading: isLoading,
                    filteredMovies: filteredMovies,
                    query: query
                )
            }
        }
        .navigationBarHidden(true)
        .task {
            await loadMovies()
        }
    }
    
    // MARK: - Functions
    private func loadMovies() async {
        isLoading = true
        error = nil
        
        do {
            allMovies = try await repo.fetchMovies()
            
            // Extract unique categories
            let uniqueCategories = Set(allMovies.map { $0.category })
            categories = ["All"] + Array(uniqueCategories).sorted()
            
            // Show all movies initially
            filteredMovies = allMovies
            
        } catch {
            self.error = "Filmler yüklenemedi: \(error.localizedDescription)"
            allMovies = []
            filteredMovies = []
        }
        
        isLoading = false
    }
    
    private func debouncedSearch(_ searchText: String) {
        debouncedTask?.cancel()
        debouncedTask = Task {
            try? await Task.sleep(nanoseconds: 300_000_000) // 0.3 seconds
            if !Task.isCancelled {
                await MainActor.run {
                    filterMovies()
                }
            }
        }
    }
    
    private func filterMovies() {
        var movies = allMovies
        
        // Filter by category
        if selectedCategory != "All" {
            movies = movies.filter { $0.category == selectedCategory }
        }
        
        // Filter by search query
        if !query.isEmpty {
            movies = movies.filter { movie in
                movie.name.localizedCaseInsensitiveContains(query) ||
                movie.category.localizedCaseInsensitiveContains(query) ||
                movie.director.localizedCaseInsensitiveContains(query)
            }
        }
        
        filteredMovies = movies
    }
}
