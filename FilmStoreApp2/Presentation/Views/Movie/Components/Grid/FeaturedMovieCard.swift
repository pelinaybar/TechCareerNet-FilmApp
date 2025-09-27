import SwiftUI

// MARK: - Öne Çıkan Film Kartı Component'i
struct FeaturedMovieCard: View {
    let movie: Movie
    
    private func movieImageURL(_ imageName: String) -> URL? {
        let baseURL = "http://kasimadalan.pe.hu/movies/images/"
        return URL(string: baseURL + imageName)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            AsyncImage(url: movieImageURL(movie.image)) { img in
                img.resizable().scaledToFill()
            } placeholder: {
                Rectangle()
                    .fill(.white.opacity(0.1))
            }
            .frame(height: 200)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            
            VStack(alignment: .leading, spacing: 8) {
                Text(movie.name)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                
                HStack(spacing: 8) {
                    Image(systemName: "star.fill")
                        .font(.system(size: 14))
                        .foregroundStyle(.yellow)
                    
                    Text(String(format: "%.1f", movie.rating))
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(.white.opacity(0.8))
                    
                    Spacer()
                    
                    Text("₺\(movie.price)")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(.blue)
                }
            }
        }
    }
}
