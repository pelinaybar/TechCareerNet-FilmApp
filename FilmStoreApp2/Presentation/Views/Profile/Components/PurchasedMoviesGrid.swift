import SwiftUI

// MARK: - Satın Alınan Filmler Grid'i
struct PurchasedMoviesGrid: View {
    let movies: [Movie]
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 16) {
                ForEach(movies) { movie in
                    NavigationLink(value: movie) {
                        PurchasedMovieCard(movie: movie)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 100)
        }
    }
}
