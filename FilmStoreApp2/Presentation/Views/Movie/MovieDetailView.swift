import SwiftUI

// MARK: - Film Detay Görünümü
struct MovieDetailView: View {
    // MARK: - Özellikler
    let movie: Movie
    let currentUser: String

    // MARK: - Durum Nesneleri
    @StateObject private var vm = MovieDetailViewModel(user: "pelin_aybar")
    @StateObject private var moviesVM = MoviesViewModel()
    
    // MARK: - Durum Özellikleri
    @State private var selectedTab = 0
    @State private var showReservationAlert = false
    @State private var isReserved = false
    
    // MARK: - Ortam
    @Environment(\.dismiss) private var dismiss
    
    // MARK: - Computed Properties
    private var movieCategory: String? {
        // İlk 10 film "Upcoming" (Dune hariç), son 10 film + Dune "Now playing"
        let upcomingMovies = Array(moviesVM.movies.prefix(10)).filter { $0.name != "Dune" }
        
        if upcomingMovies.contains(where: { $0.name == movie.name }) {
            return "Upcoming"
        }
        
        // Diğer filmler (Dune dahil) "Now playing"
        return "Now playing"
    }
    
    // MARK: - Helper Functions
    private var reservationKey: String {
        return "reserved_\(movie.id)"
    }
    
    private func loadReservationStatus() {
        isReserved = UserDefaults.standard.bool(forKey: reservationKey)
    }
    
    private func saveReservationStatus() {
        UserDefaults.standard.set(isReserved, forKey: reservationKey)
    }

    // MARK: - Ana Görünüm
    var body: some View {
        ZStack {
            // Dark background
            Color.black.ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    // MARK: - Hero Section
                    MovieDetailHero(movie: movie)
                    
                    // MARK: - Tabs
                    MovieDetailTabs(movie: movie, selectedTab: $selectedTab)
                    
                    // MARK: - Content based on selected tab
                    MovieDetailContent(movie: movie, selectedTab: $selectedTab)
                }
            }
        }
        .navigationBarHidden(true)
        .overlay(alignment: .top) {
            // Custom navigation bar
            MovieDetailHeader(movie: movie)
        }
        .overlay(alignment: .bottom) {
            // Bottom action bar
            MovieDetailActionBar(
                movie: movie,
                movieCategory: movieCategory,
                isReserved: isReserved,
                showReservationAlert: $showReservationAlert
            )
        }
        .onAppear {
            RecentStore.shared.add(movie)
            loadReservationStatus()
        }
        .task {
            await moviesVM.load()
        }
        .alert("Rezervasyon", isPresented: $showReservationAlert) {
            Button("Tamam") { 
                isReserved = true
                saveReservationStatus()
            }
        } message: {
            Text("'\(movie.name)' filmi rezerve edildi! Film çıktığında bildirim alacaksınız.")
        }
    }
}