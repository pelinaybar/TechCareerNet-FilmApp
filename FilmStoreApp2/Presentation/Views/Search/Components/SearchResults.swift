import SwiftUI

// MARK: - Arama Sonuçları
struct SearchResults: View {
    let isLoading: Bool
    let filteredMovies: [Movie]
    let query: String
    
    var body: some View {
        Group {
            if isLoading {
                loadingView
            } else if filteredMovies.isEmpty && !query.isEmpty {
                noResultsView
            } else if filteredMovies.isEmpty {
                emptyStateView
            } else {
                moviesGrid
            }
        }
    }
    
    // MARK: - Loading View
    private var loadingView: some View {
        VStack {
            ProgressView()
                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                .scaleEffect(1.5)
            Text("Yükleniyor...")
                .font(.system(size: 16))
                .foregroundStyle(.white.opacity(0.7))
                .padding(.top, 16)
        }
    }
    
    // MARK: - No Results View
    private var noResultsView: some View {
        VStack(spacing: 24) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 64))
                .foregroundStyle(.white.opacity(0.3))
            
            VStack(spacing: 8) {
                Text("Sonuç Bulunamadı")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.white)
                
                Text("'\(query)' için arama sonucu bulunamadı")
                    .font(.system(size: 16))
                    .foregroundStyle(.white.opacity(0.7))
                    .multilineTextAlignment(.center)
            }
        }
        .padding(.horizontal, 40)
    }
    
    // MARK: - Empty State View
    private var emptyStateView: some View {
        VStack(spacing: 24) {
            Image(systemName: "film")
                .font(.system(size: 64))
                .foregroundStyle(.white.opacity(0.3))
            
            VStack(spacing: 8) {
                Text("Film Ara")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.white)
                
                Text("Kategorilere göre film arayabilir veya arama yapabilirsiniz")
                    .font(.system(size: 16))
                    .foregroundStyle(.white.opacity(0.7))
                    .multilineTextAlignment(.center)
            }
        }
        .padding(.horizontal, 40)
    }
    
    // MARK: - Movies Grid
    private var moviesGrid: some View {
        ScrollView(showsIndicators: false) {
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 16) {
                ForEach(filteredMovies) { movie in
                    NavigationLink(value: movie) {
                        SearchMovieCard(movie: movie)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 100)
        }
    }
}
