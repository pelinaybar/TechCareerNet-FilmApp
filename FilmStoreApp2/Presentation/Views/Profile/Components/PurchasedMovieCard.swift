import SwiftUI

// MARK: - Satın Alınan Film Kartı
struct PurchasedMovieCard: View {
    let movie: Movie
    @State private var showPlayer = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .topTrailing) {
                AsyncImage(url: movieImageURL(movie.image)) { img in
                    img.resizable().scaledToFill()
                } placeholder: {
                    Rectangle()
                        .fill(.white.opacity(0.1))
                        .overlay(
                            Image(systemName: "photo")
                                .font(.system(size: 24))
                                .foregroundStyle(.white.opacity(0.3))
                        )
                }
                .frame(height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                
                // Play button overlay
                Button {
                    showPlayer = true
                } label: {
                    Image(systemName: "play.circle.fill")
                        .font(.system(size: 40))
                        .foregroundStyle(.white)
                        .background(.black.opacity(0.6))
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
        .background(Color.black.opacity(0.7))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .sheet(isPresented: $showPlayer) {
            MoviePlayerView(movie: movie)
        }
    }
    
    // MARK: - Helper Functions
    private func movieImageURL(_ imageName: String) -> URL? {
        let baseURL = "http://kasimadalan.pe.hu/movies/images/"
        return URL(string: baseURL + imageName)
    }
}
