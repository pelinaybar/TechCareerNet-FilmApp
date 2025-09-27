import SwiftUI

// MARK: - Kategori Tab Component'i
struct CategoryTab: View {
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

// MARK: - Kategori Tab With Label Component'i
struct CategoryTabWithLabel: View {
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
