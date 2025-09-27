import SwiftUI

// MARK: - Kategori Etiketi Component'i
struct CategoryLabel: View {
    let category: String
    
    private var labelColor: Color {
        switch category {
        case "Upcoming":
            return .orange
        case "Top rated":
            return .yellow
        case "Popular":
            return .green
        default:
            return .blue
        }
    }
    
    private var labelText: String {
        switch category {
        case "Upcoming":
            return "Yakında"
        case "Top rated":
            return "En İyi"
        case "Popular":
            return "Popüler"
        default:
            return "Şimdi"
        }
    }
    
    var body: some View {
        Text(labelText)
            .font(.system(size: 10, weight: .bold))
            .foregroundStyle(.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(labelColor)
            .clipShape(Capsule())
    }
}
