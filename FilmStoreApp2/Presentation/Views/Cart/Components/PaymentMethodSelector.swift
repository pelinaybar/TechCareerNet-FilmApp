import SwiftUI

// MARK: - Ödeme Yöntemi Seçici
struct PaymentMethodSelector: View {
    @Binding var selectedPaymentMethod: String
    
    private let paymentMethods = [
        "Kredi/Banka Kartı",
        "Apple Pay",
        "Kapıda Ödeme"
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Ödeme Yöntemi")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(.white)
            
            VStack(spacing: 12) {
                ForEach(paymentMethods, id: \.self) { method in
                    Button {
                        selectedPaymentMethod = method
                    } label: {
                        HStack {
                            Image(systemName: paymentIcon(for: method))
                                .font(.system(size: 20))
                                .foregroundStyle(.white)
                                .frame(width: 30)
                            
                            Text(method)
                                .font(.system(size: 16))
                                .foregroundStyle(.white)
                            
                            Spacer()
                            
                            if selectedPaymentMethod == method {
                                Image(systemName: "checkmark.circle.fill")
                                    .font(.system(size: 20))
                                    .foregroundStyle(.blue)
                            } else {
                                Image(systemName: "circle")
                                    .font(.system(size: 20))
                                    .foregroundStyle(.white.opacity(0.3))
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(selectedPaymentMethod == method ? .blue.opacity(0.2) : .white.opacity(0.1))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
            }
        }
    }
    
    private func paymentIcon(for method: String) -> String {
        switch method {
        case "Kredi/Banka Kartı":
            return "creditcard"
        case "Apple Pay":
            return "applelogo"
        case "Kapıda Ödeme":
            return "house"
        default:
            return "creditcard"
        }
    }
}
