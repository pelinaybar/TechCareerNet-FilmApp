import SwiftUI

// MARK: - Film Detay Hero Section Component'i
struct MovieDetailHero: View {
    let movie: Movie
    
    // MARK: - Helper Functions
    private func movieImageURL(_ imageName: String) -> URL? {
        let baseURL = "http://kasimadalan.pe.hu/movies/images/"
        return URL(string: baseURL + imageName)
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Film afişi
            AsyncImage(url: movieImageURL(movie.image)) { img in
                img.resizable().scaledToFill()
            } placeholder: {
                Rectangle()
                    .fill(.white.opacity(0.1))
            }
            .frame(height: 300)
            .clipped()
            
            // Gradient overlay
            LinearGradient(
                colors: [.clear, .black],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 100)
            .offset(y: -100)
        }
        .overlay(alignment: .bottomLeading) {
            // Film bilgileri
            VStack(alignment: .leading, spacing: 8) {
                Text(movie.name)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                
                HStack(spacing: 16) {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 14))
                            .foregroundStyle(.yellow)
                        
                        Text(String(format: "%.1f", movie.rating))
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(.white)
                    }
                    
                    Text("\(movie.year)")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(.white.opacity(0.8))
                    
                    Text(movie.category)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(.blue)
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
        }
    }
}
