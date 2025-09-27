import SwiftUI

// MARK: - Film Satır Kartı Bileşeni
struct MovieRowCard: View {
    // MARK: - Özellikler
    let movie: Movie
    
    // MARK: - Ana Görünüm
    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            AsyncImage(url: movieImageURL(movie.image)) { img in
                img.resizable().scaledToFill()
            } placeholder: {
                Rectangle().fill(.gray.opacity(0.15))
            }
            .frame(width: 88, height: 120)
            .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 6) {
                Text(movie.name)
                    .font(.headline)
                    .foregroundStyle(.primary)

                HStack(spacing: 8) {
                    Label(String(format: "%.1f", movie.rating), systemImage: "star.fill")
                        .font(.caption).foregroundStyle(.yellow)
                    Text("• \(String(movie.year))").font(.caption).foregroundStyle(.secondary)
                    Text("• \(movie.director)").lineLimit(1)
                        .font(.caption).foregroundStyle(.secondary)
                }

                Spacer(minLength: 0)
                PricePill(value: movie.price)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
    }
    
    // MARK: - Helper Functions
    private func movieImageURL(_ imageName: String) -> URL? {
        let baseURL = "http://kasimadalan.pe.hu/movies/images/"
        return URL(string: baseURL + imageName)
    }
}
