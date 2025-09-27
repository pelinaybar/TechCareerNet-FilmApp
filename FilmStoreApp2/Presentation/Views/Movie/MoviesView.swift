import SwiftUI

// MARK: - Filmler Görünümü
struct MoviesView: View {
    // MARK: - Durum Nesneleri
    @StateObject private var vm = MoviesViewModel()
    
    // MARK: - Durum Özellikleri
    @State private var selectedCategory: String? = nil
    @Binding var selectedTab: Int

    // MARK: - Ana Görünüm
    var body: some View {
        ZStack {
            // Dark background
            Color.black.ignoresSafeArea()
            
            if vm.isLoading {
                loadingView
            } else if let err = vm.error {
                errorView(err)
            } else {
                mainContent
            }
        }
        .navigationBarHidden(true)
        .overlay(alignment: .top) {
            // Custom navigation bar
            customNavigationBar
        }
        .task { await vm.load() }
    }
    
    // MARK: - Yükleme Görünümü
    private var loadingView: some View {
        VStack(spacing: 24) {
            ProgressView()
                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                .scaleEffect(1.5)
            Text("Loading...")
                .font(.system(size: 16))
                .foregroundStyle(.white.opacity(0.7))
        }
    }
    
    // MARK: - Error View
    private func errorView(_ error: String) -> some View {
        VStack(spacing: 16) {
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 48))
                .foregroundStyle(.red)
            Text("Error")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(.white)
            Text(error)
                .font(.system(size: 16))
                .foregroundStyle(.white.opacity(0.7))
                .multilineTextAlignment(.center)
        }
        .padding(.horizontal, 40)
    }
    
    // MARK: - Main Content
    private var mainContent: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 24) {
                // Hero section
                heroSection
                
                // Category tabs
                categoryTabs
                
                // Movie grid
                movieGrid
            }
            .padding(.top, 60) // Space for custom nav bar
        }
    }
    
    // MARK: - Custom Navigation Bar
    private var customNavigationBar: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("What do you want to watch?")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.white)
            }
            
            Spacer()
            
            Button {
                selectedTab = 1 // Search tab'ına geç
            } label: {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(12)
                    .background(.white.opacity(0.1))
                    .clipShape(Circle())
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 10)
        .background(.black.opacity(0.8))
    }
    
    // MARK: - Hero Section
    private var heroSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Search bar
            Button {
                selectedTab = 1 // Search tab'ına geç
            } label: {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.white.opacity(0.6))
                    
                    Text("Search")
                        .font(.system(size: 16))
                        .foregroundStyle(.white.opacity(0.6))
                    
                    Spacer()
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(.white.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .padding(.horizontal, 20)
            }
            .buttonStyle(.plain)
            
            // Featured movies
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(Array(vm.trending.prefix(4))) { movie in
                        NavigationLink(value: movie) {
                            FeaturedMovieCard(movie: movie)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
    }
    
    // MARK: - Category Tabs
    private var categoryTabs: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                CategoryTabWithLabel(
                    title: "Now playing",
                    isSelected: selectedCategory == nil
                ) {
                    selectedCategory = nil
                }
                CategoryTabWithLabel(
                    title: "Upcoming",
                    isSelected: selectedCategory == "Upcoming"
                ) {
                    selectedCategory = "Upcoming"
                }
                CategoryTabWithLabel(
                    title: "Top rated",
                    isSelected: selectedCategory == "Top rated"
                ) {
                    selectedCategory = "Top rated"
                }
                CategoryTabWithLabel(
                    title: "Popular",
                    isSelected: selectedCategory == "Popular"
                ) {
                    selectedCategory = "Popular"
                }
            }
            .padding(.horizontal, 20)
        }
    }
    
    // MARK: - Movie Grid
    private var movieGrid: some View {
        LazyVGrid(columns: [
            GridItem(.flexible()),
            GridItem(.flexible())
        ], spacing: 16) {
            ForEach(moviesForSelectedCategory) { movie in
                NavigationLink(value: movie) {
                    MovieGridCard(movie: movie, category: selectedCategory)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 20)
    }
    
    // MARK: - Computed Properties
    private var moviesForSelectedCategory: [Movie] {
        switch selectedCategory {
        case "Upcoming":
            // İlk 10 filmi "Upcoming" yap (Dune hariç)
            let upcomingMovies = Array(vm.movies.prefix(10)).filter { $0.name != "Dune" }
            return upcomingMovies
        case "Top rated":
            return vm.topRated // Top rated için topRated filmleri kullan
        case "Popular":
            return vm.movies.sorted { $0.rating > $1.rating } // Popular için rating'e göre sırala
        default:
            // Son 10 filmi "Now playing" yap + Dune filmini ekle
            var nowPlayingMovies = Array(vm.movies.suffix(10))
            if let duneMovie = vm.movies.first(where: { $0.name == "Dune" }) {
                nowPlayingMovies.append(duneMovie)
            }
            return nowPlayingMovies
        }
    }
}
