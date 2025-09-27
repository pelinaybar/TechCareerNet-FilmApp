import SwiftUI

// MARK: - Arama Kategori Filtresi
struct SearchCategoryFilter: View {
    let categories: [String]
    @Binding var selectedCategory: String
    let onCategorySelected: () -> Void
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(categories, id: \.self) { category in
                    Button {
                        selectedCategory = category
                        onCategorySelected()
                    } label: {
                        Text(category)
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(selectedCategory == category ? .black : .white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(selectedCategory == category ? .white : .white.opacity(0.1))
                            .clipShape(Capsule())
                    }
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.vertical, 16)
    }
}
