import SwiftUI

// MARK: - Tüm Filmler Görünümü
struct AllMoviesView: View {
    // MARK: - Özellikler
    let movies: [Movie]
    let title: String
    
    // MARK: - Ana Görünüm
    var body: some View {
        ZStack {
            LinearGradient(colors: [.bgDeepTop, .bgDeepBottom],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                LazyVGrid(columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ], spacing: 16) {
                    ForEach(movies) { movie in
                        NavigationLink(value: movie) {
                            VStack(alignment: .leading, spacing: 8) {
                                AsyncImage(url: movieImageURL(movie.image)) { img in
                                    img.resizable().scaledToFill()
                                } placeholder: {
                                    Rectangle().fill(.white.opacity(0.06))
                                }
                                .frame(height: 200)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(movie.name)
                                        .font(.headline)
                                        .foregroundStyle(.white)
                                        .lineLimit(2)
                                    
                                    HStack(spacing: 8) {
                                        Label(String(format: "%.1f", movie.rating), systemImage: "star.fill")
                                            .font(.caption)
                                            .foregroundStyle(.yellow)
                                        Text("₺\(movie.price)")
                                            .font(.caption)
                                            .foregroundStyle(.white.opacity(0.8))
                                    }
                                }
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
                .padding(.vertical)
            }
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(.black.opacity(0.7), for: .navigationBar)
        .navigationDestination(for: Movie.self) { movie in
            MovieDetailView(movie: movie, currentUser: "pelin_aybar")
        }
    }
}

#Preview {
    NavigationStack {
        AllMoviesView(movies: [], title: "Test")
    }
}
