import SwiftUI

// MARK: - Sepet Alt Kısmı
struct CartFooter: View {
    let totalPrice: Int
    let selectedCount: Int
    let onPayment: () -> Void
    let onRemoveSelected: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            // Toplam ve ödeme butonu
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Toplam")
                        .font(.system(size: 16))
                        .foregroundStyle(.white.opacity(0.7))
                    
                    Text("₺\(totalPrice)")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(.white)
                }
                
                Spacer()
                
                Button {
                    onPayment()
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "creditcard.fill")
                        Text("Ödeme Yap")
                    }
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(.green)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .disabled(selectedCount == 0)
            }
            
            // Seçili öğeleri kaldır butonu
            if selectedCount > 0 {
                Button {
                    onRemoveSelected()
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "trash.fill")
                        Text("Seçilenleri Sil (\(selectedCount))")
                    }
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(.red.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 20)
        .background(Color.black.opacity(0.9).ignoresSafeArea())
    }
}
