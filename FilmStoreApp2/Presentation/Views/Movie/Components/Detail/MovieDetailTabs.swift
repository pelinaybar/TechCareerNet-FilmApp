import SwiftUI

// MARK: - Film Detay Tab Component'i
struct MovieDetailTabs: View {
    let movie: Movie
    @Binding var selectedTab: Int
    
    var body: some View {
        HStack(spacing: 0) {
            TabButton(title: "Detaylar", isSelected: selectedTab == 0) {
                selectedTab = 0
            }
            
            TabButton(title: "Yorumlar", isSelected: selectedTab == 1) {
                selectedTab = 1
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 20)
    }
}

// MARK: - Tab Button Component'i
struct TabButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(isSelected ? .white : .white.opacity(0.6))
                
                Rectangle()
                    .fill(isSelected ? .white : .clear)
                    .frame(height: 2)
            }
        }
        .frame(maxWidth: .infinity)
    }
}
