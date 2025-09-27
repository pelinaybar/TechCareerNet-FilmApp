import SwiftUI

// MARK: - Sepet Hata Görünümü
struct CartErrorView: View {
    let errorMessage: String
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 48))
                .foregroundStyle(.red)
            Text("Hata")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(.white)
            Text(errorMessage)
                .font(.system(size: 16))
                .foregroundStyle(.white.opacity(0.7))
                .multilineTextAlignment(.center)
        }
        .padding(.horizontal, 40)
    }
}
