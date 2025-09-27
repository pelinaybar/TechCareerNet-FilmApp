import SwiftUI

// MARK: - Film Detaylar Tab'ı
struct MovieDetailsTab: View {
    let movie: Movie
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                // Film açıklaması
                VStack(alignment: .leading, spacing: 12) {
                    Text("Açıklama")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(.white)
                    
                    Text(movie.description)
                        .font(.system(size: 14))
                        .foregroundStyle(.white.opacity(0.8))
                        .lineSpacing(4)
                }
                
                // Film bilgileri
                VStack(alignment: .leading, spacing: 12) {
                    Text("Film Bilgileri")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(.white)
                    
                    VStack(spacing: 8) {
                        InfoRow(title: "Yönetmen", value: movie.director)
                        InfoRow(title: "Kategori", value: movie.category)
                        InfoRow(title: "Yıl", value: "\(movie.year)")
                        InfoRow(title: "Puan", value: String(format: "%.1f/10", movie.rating))
                    }
                }
                
                // Film özellikleri
                VStack(alignment: .leading, spacing: 12) {
                    Text("Özellikler")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(.white)
                    
                    VStack(spacing: 8) {
                        FeatureRow(icon: "star.fill", title: "IMDb Puanı", value: String(format: "%.1f", movie.rating))
                        FeatureRow(icon: "calendar", title: "Çıkış Yılı", value: "\(movie.year)")
                        FeatureRow(icon: "tag.fill", title: "Kategori", value: movie.category)
                        FeatureRow(icon: "person.fill", title: "Yönetmen", value: movie.director)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 100)
        }
    }
}
