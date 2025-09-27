import SwiftUI

// MARK: - Banner Görünümü Bileşeni
struct BannerView: View {
    // MARK: - Özellikler
    let text: String
    let isSuccess: Bool
    @Binding var showBanner: Bool
    
    // MARK: - Ana Görünüm
    var body: some View {
        HStack {
            Image(systemName: isSuccess ? "checkmark.circle.fill" : "exclamationmark.triangle.fill")
                .foregroundStyle(isSuccess ? .green : .red)
            
            Text(text)
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(.white)
            
            Spacer()
            
            Button {
                showBanner = false
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(.white.opacity(0.8))
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(isSuccess ? .green.opacity(0.9) : .red.opacity(0.9))
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .padding(.horizontal, 20)
        .padding(.top, 10)
    }
}
