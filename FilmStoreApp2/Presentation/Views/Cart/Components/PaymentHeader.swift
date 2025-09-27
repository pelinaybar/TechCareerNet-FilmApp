import SwiftUI

// MARK: - Ödeme Başlığı
struct PaymentHeader: View {
    let totalAmount: Double
    
    var body: some View {
        VStack(spacing: 24) {
            // Başlık
            VStack(spacing: 8) {
                Text("Ödeme")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.white)
                
                Text("Satın alımınızı tamamlayın")
                    .font(.system(size: 16))
                    .foregroundStyle(.white.opacity(0.7))
            }
            .padding(.top, 20)
            
            // Toplam tutar
            VStack(spacing: 8) {
                Text("Toplam Tutar")
                    .font(.system(size: 16))
                    .foregroundStyle(.white.opacity(0.7))
                
                Text("₺\(Int(totalAmount))")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundStyle(.white)
            }
            .padding(.vertical, 20)
            .padding(.horizontal, 30)
            .background(.white.opacity(0.1))
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }
}
