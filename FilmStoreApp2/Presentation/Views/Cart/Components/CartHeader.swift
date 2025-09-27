import SwiftUI

// MARK: - Sepet Başlığı
struct CartHeader: View {
    let totalPrice: Int
    let selectedCount: Int
    let onSelectAll: () -> Void
    let onClearSelection: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            // Başlık ve toplam
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Sepetim")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(.white)
                    
                    Text("\(selectedCount) öğe seçildi")
                        .font(.system(size: 14))
                        .foregroundStyle(.white.opacity(0.7))
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    Text("Toplam")
                        .font(.system(size: 14))
                        .foregroundStyle(.white.opacity(0.7))
                    
                    Text("₺\(totalPrice)")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundStyle(.white)
                }
            }
            
            // Seçim butonları
            HStack(spacing: 12) {
                Button {
                    onSelectAll()
                } label: {
                    Text("Tümünü Seç")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(.blue.opacity(0.2))
                        .clipShape(Capsule())
                }
                
                Button {
                    onClearSelection()
                } label: {
                    Text("Seçimi Temizle")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(.red.opacity(0.2))
                        .clipShape(Capsule())
                }
                
                Spacer()
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 10)
    }
}
