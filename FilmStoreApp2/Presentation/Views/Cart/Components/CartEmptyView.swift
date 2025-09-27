import SwiftUI

// MARK: - Sepet Boş Görünümü
struct CartEmptyView: View {
    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "cart")
                .font(.system(size: 64))
                .foregroundStyle(.white.opacity(0.3))
            
            VStack(spacing: 8) {
                Text("Sepetiniz Boş")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.white)
                
                Text("Film eklemek için filmler sayfasını ziyaret edin")
                    .font(.system(size: 16))
                    .foregroundStyle(.white.opacity(0.7))
                    .multilineTextAlignment(.center)
            }
        }
        .padding(.horizontal, 40)
    }
}
