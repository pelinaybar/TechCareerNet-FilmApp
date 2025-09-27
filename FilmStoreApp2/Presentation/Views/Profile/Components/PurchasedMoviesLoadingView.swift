import SwiftUI

// MARK: - Satın Alınan Filmler Yükleme Görünümü
struct PurchasedMoviesLoadingView: View {
    var body: some View {
        VStack {
            ProgressView()
                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                .scaleEffect(1.5)
            Text("Yükleniyor...")
                .font(.system(size: 16))
                .foregroundStyle(.white.opacity(0.7))
                .padding(.top, 16)
        }
    }
}
