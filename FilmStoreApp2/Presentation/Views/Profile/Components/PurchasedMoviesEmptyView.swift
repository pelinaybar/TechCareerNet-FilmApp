import SwiftUI

// MARK: - Satın Alınan Filmler Boş Görünümü
struct PurchasedMoviesEmptyView: View {
    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "play.rectangle")
                .font(.system(size: 64))
                .foregroundStyle(.white.opacity(0.3))
            
            VStack(spacing: 8) {
                Text("Watch List Boş")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.white)
                
                Text("Satın aldığınız filmler burada görünecek")
                    .font(.system(size: 16))
                    .foregroundStyle(.white.opacity(0.7))
                    .multilineTextAlignment(.center)
            }
        }
        .padding(.horizontal, 40)
    }
}
