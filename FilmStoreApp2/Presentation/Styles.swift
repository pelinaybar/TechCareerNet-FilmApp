import SwiftUI

// MARK: - Buton Stilleri
struct PrimaryButton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity)
            .background(RoundedRectangle(cornerRadius: 12).fill(configuration.isPressed ? Color.gray.opacity(0.4) : Color.gray.opacity(0.2)))
    }
}

// MARK: - Yardımcı Fonksiyonlar
func proxiedGET(_ original: String) -> String {
    // AllOrigins: GET için raw dönüş veriyor
    guard let enc = original.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) else {
        return original
    }
    return "https://api.allorigins.win/raw?url=\(enc)"
}

func movieImageURL(_ name: String) -> URL? {
    // DOĞRUDAN backend
    URL(string: "http://kasimadalan.pe.hu/movies/images/\(name)")
}

// MARK: - Renk Tema Uzantıları
extension Color {
    static let brand      = Color(.systemIndigo)
    static let brandSoft  = Color(.systemIndigo).opacity(0.12)
    static let cardBG     = Color(.secondarySystemBackground)

    // Netflix benzeri vurgu ve arkaplan renkleri
    static let netflixRed = Color(red: 229/255, green: 9/255, blue: 20/255)
    static let bgDeepTop  = Color.black
    static let bgDeepBottom = Color(.sRGB, red: 0.07, green: 0.07, blue: 0.09, opacity: 1)
}

// MARK: - Görünüm Değiştiricileri
struct GlassCard: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(RoundedRectangle(cornerRadius: 16).fill(Color.cardBG))
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(.black.opacity(0.06), lineWidth: 1))
            .shadow(color: .black.opacity(0.06), radius: 12, x: 0, y: 8)
    }
}

// MARK: - Görünüm Uzantıları
extension View {
    func glassCard() -> some View { modifier(GlassCard()) }
    
    // Global koyu degrade arkaplan
    func darkGradientBackground() -> some View {
        background(
            LinearGradient(colors: [.bgDeepTop, .bgDeepBottom],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
        )
    }
    
    // İnce cam efekti kart
    func glassCardSecondary() -> some View {
        self
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.white.opacity(0.08), lineWidth: 1)
            )
    }
}

// MARK: - Kullanıcı Arayüzü Bileşenleri


// MARK: - Dolu Gradyan Buton Stili
struct FilledGradientButtonStyle: ButtonStyle {
    // MARK: - Özellikler
    var tint: Color = .brand
    
    // MARK: - Ana Görünüm
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity)
            .background(
                LinearGradient(colors: [tint, tint.opacity(0.85)],
                               startPoint: .topLeading, endPoint: .bottomTrailing)
            )
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(.white.opacity(0.25), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .shadow(color: tint.opacity(0.25), radius: 14, x: 0, y: 10)
            .foregroundStyle(.white)
    }
}