import SwiftUI

// MARK: - Kaydedilen Filmler Görünümü
struct SavedMoviesView: View {
    // MARK: - Durum Nesneleri
    @StateObject private var savedStore = SavedMoviesStore.shared
    
    // MARK: - Ortam
    @Environment(\.dismiss) private var dismiss
    
    // MARK: - Ana Görünüm
    var body: some View {
        NavigationView {
            ZStack {
                // Dark background
                Color.black.ignoresSafeArea()
                
                if savedStore.savedMovies.isEmpty {
                    VStack(spacing: 24) {
                        Image(systemName: "bookmark")
                            .font(.system(size: 64))
                            .foregroundStyle(.white.opacity(0.3))
                        
                        VStack(spacing: 8) {
                            Text("Kaydedilen Film Yok")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundStyle(.white)
                            
                            Text("Beğendiğiniz filmleri kaydetmek için bookmark butonunu kullanın")
                                .font(.system(size: 16))
                                .foregroundStyle(.white.opacity(0.7))
                                .multilineTextAlignment(.center)
                        }
                    }
                    .padding(.horizontal, 40)
                } else {
                    ScrollView(showsIndicators: false) {
                        LazyVGrid(columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ], spacing: 16) {
                            ForEach(savedStore.savedMovies) { movie in
                                NavigationLink(value: movie) {
                                    SavedMovieCard(movie: movie)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 20)
                    }
                }
            }
            .navigationTitle("Kaydedilen Filmler")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Tamam") {
                        dismiss()
                    }
                    .foregroundStyle(.white)
                }
            }
            .toolbarBackground(.black.opacity(0.8), for: .navigationBar)
        }
        .navigationDestination(for: Movie.self) { movie in
            MovieDetailView(movie: movie, currentUser: "pelin_aybar")
        }
    }
}

struct SavedMovieCard: View {
    let movie: Movie
    @StateObject private var savedStore = SavedMoviesStore.shared
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .topTrailing) {
                AsyncImage(url: movieImageURL(movie.image)) { img in
                    img.resizable().scaledToFill()
                } placeholder: {
                    Rectangle()
                        .fill(.white.opacity(0.1))
                }
                .frame(height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                
                // Remove from saved button
                Button {
                    savedStore.remove(movie)
                } label: {
                    Image(systemName: "bookmark.fill")
                        .font(.system(size: 16))
                        .foregroundStyle(.yellow)
                        .padding(8)
                        .background(.black.opacity(0.7))
                        .clipShape(Circle())
                }
                .padding(8)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(movie.name)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                
                HStack(spacing: 8) {
                    Image(systemName: "star.fill")
                        .font(.system(size: 12))
                        .foregroundStyle(.yellow)
                    
                    Text(String(format: "%.1f", movie.rating))
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(.white.opacity(0.8))
                    
                    Spacer()
                    
                    Text("₺\(movie.price)")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(.green)
                }
            }
        }
    }
}

#Preview {
    SavedMoviesView()
}
