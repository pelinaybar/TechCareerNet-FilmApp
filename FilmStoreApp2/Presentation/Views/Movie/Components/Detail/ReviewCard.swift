import SwiftUI

// MARK: - Yorum Kartı Component'i
struct ReviewCard: View {
    let author: String
    let rating: Double
    let comment: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Yazar ve puan
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(author)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.white)
                    
                    HStack(spacing: 4) {
                        ForEach(1...5, id: \.self) { star in
                            Image(systemName: star <= Int(rating) ? "star.fill" : "star")
                                .font(.system(size: 12))
                                .foregroundStyle(.yellow)
                        }
                        Text(String(format: "%.1f", rating))
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(.white.opacity(0.7))
                    }
                }
                
                Spacer()
                
                Text("2 gün önce")
                    .font(.system(size: 12))
                    .foregroundStyle(.white.opacity(0.5))
            }
            
            // Yorum metni
            Text(comment)
                .font(.system(size: 14))
                .foregroundStyle(.white.opacity(0.8))
                .lineSpacing(2)
        }
        .padding(16)
        .background(.white.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
