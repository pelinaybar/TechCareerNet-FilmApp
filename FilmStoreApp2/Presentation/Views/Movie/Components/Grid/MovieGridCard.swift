import SwiftUI

// MARK: - Film Grid Kartı Component'i
struct MovieGridCard: View {
    let movie: Movie
    let category: String?
    
    init(movie: Movie, category: String? = nil) {
        self.movie = movie
        self.category = category
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            MovieGridCardImage(movie: movie, category: category)
            MovieGridCardInfo(movie: movie, category: category)
        }
        .background(Color.black.opacity(0.7))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}