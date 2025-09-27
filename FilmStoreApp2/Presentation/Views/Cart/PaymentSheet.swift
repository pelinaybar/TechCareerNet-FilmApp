import SwiftUI

// MARK: - Ödeme Sayfası
struct PaymentSheet: View {
    // MARK: - Özellikler
    @Binding var isPresented: Bool
    let totalAmount: Double
    let onPaymentComplete: () -> Void
    
    // MARK: - Durum Özellikleri
    @State private var selectedPaymentMethod = "Kredi/Banka Kartı"
    @State private var isProcessing = false
    
    
    // MARK: - Ana Görünüm
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(spacing: 24) {
                    PaymentHeader(totalAmount: totalAmount)
                    
                    PaymentMethodSelector(selectedPaymentMethod: $selectedPaymentMethod)
                    
                    Spacer()
                    
                    PaymentActions(
                        isProcessing: isProcessing,
                        onPaymentComplete: processPayment,
                        onCancel: { isPresented = false }
                    )
                }
                .padding(.horizontal, 20)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("İptal") {
                        isPresented = false
                    }
                    .foregroundStyle(.white)
                }
            }
        }
    }
    
    // MARK: - Ödeme İşleme
    private func processPayment() {
        isProcessing = true
        
        // Simüle edilmiş ödeme işlemi
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            isProcessing = false
            onPaymentComplete()
            isPresented = false
        }
    }
}

