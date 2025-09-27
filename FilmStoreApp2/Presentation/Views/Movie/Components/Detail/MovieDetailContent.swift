import SwiftUI

// MARK: - Film Detay İçerik Component'i
struct MovieDetailContent: View {
    let movie: Movie
    @Binding var selectedTab: Int
    
    var body: some View {
        VStack(spacing: 0) {
            if selectedTab == 0 {
                MovieDetailsTab(movie: movie)
            } else {
                MovieReviewsTab(movie: movie)
            }
        }
    }
}

