import SwiftUI

// MARK: - Arama Başlığı
struct SearchHeader: View {
    @Binding var query: String
    @FocusState.Binding var isFocused: Bool
    
    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 12) {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.white.opacity(0.6))
                    
                    TextField("Film ara...", text: $query)
                        .textInputAutocapitalization(.never)
                        .disableAutocorrection(true)
                        .focused($isFocused)
                        .foregroundStyle(.white)
                    
                    if !query.isEmpty {
                        Button {
                            query = ""
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundStyle(.white.opacity(0.6))
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(.white.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
        }
    }
}
