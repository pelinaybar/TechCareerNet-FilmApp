import SwiftUI

// MARK: - Film Grid Kartı Görseli
struct MovieGridCardImage: View {
    let movie: Movie
    let category: String?
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            AsyncImage(url: movieImageURL(movie.image)) { img in
                img.resizable().scaledToFill()
            } placeholder: {
                Rectangle()
                    .fill(.white.opacity(0.1))
            }
            .frame(height: 200)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            
            // Kategori etiketi
            if let category = category {
                CategoryLabel(category: category)
                    .padding(8)
            }
        }
    }
    
    // MARK: - Helper Functions
    private func movieImageURL(_ imageName: String) -> URL? {
        let baseURL = "http://kasimadalan.pe.hu/movies/images/"
        return URL(string: baseURL + imageName)
    }
}
