import SwiftUI

// MARK: - Arama Film Kartı
struct SearchMovieCard: View {
    let movie: Movie
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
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
                    
                    Text(movie.category)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(.blue)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(.blue.opacity(0.2))
                        .clipShape(Capsule())
                }
                
                Text("₺\(movie.price)")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(.green)
            }
        }
    }
    
    // MARK: - Helper Functions
    private func movieImageURL(_ imageName: String) -> URL? {
        let baseURL = "http://kasimadalan.pe.hu/movies/images/"
        return URL(string: baseURL + imageName)
    }
}
