import SwiftUI

// MARK: - Fiyat Pili Bileşeni
struct PricePill: View {
    // MARK: - Özellikler
    let value: Int
    
    // MARK: - Ana Görünüm
    var body: some View {
        Text("₺\(value)")
            .font(.caption.weight(.semibold))
            .foregroundStyle(.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(.blue)
            .clipShape(Capsule())
    }
}
