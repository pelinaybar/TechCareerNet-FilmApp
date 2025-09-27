import SwiftUI

// MARK: - Film Grid Kartı Bilgileri
struct MovieGridCardInfo: View {
    let movie: Movie
    let category: String?
    @State private var showReservationAlert = false
    @State private var isReserved = false
    @State private var showBanner = false
    @State private var bannerText = ""
    @State private var bannerIsSuccess = false
    @EnvironmentObject private var cartVM: CartViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(movie.name)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(.white)
                .lineLimit(2)
            
            HStack(spacing: 8) {
                Image(systemName: "star.fill")
                    .font(.system(size: 12))
                    .foregroundStyle(.yellow)
                
                Text(String(format: "%.1f", movie.rating))
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(.white.opacity(0.8))
                
                Spacer()
                
                // Aksiyon butonu
                actionButton
            }
        }
        .alert("Rezervasyon", isPresented: $showReservationAlert) {
            Button("Tamam") {
                isReserved = true
                saveReservationStatus()
            }
        } message: {
            Text("'\(movie.name)' filmi rezerve edildi! Film çıktığında bildirim alacaksınız.")
        }
        .onAppear {
            loadReservationStatus()
        }
        .overlay(alignment: .top) {
            if showBanner {
                BannerView(text: bannerText, isSuccess: bannerIsSuccess, showBanner: $showBanner)
                    .transition(.move(edge: .top).combined(with: .opacity))
                    .animation(.easeInOut(duration: 0.3), value: showBanner)
            }
        }
        .onChange(of: showBanner) { _, newValue in
            if newValue {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    showBanner = false
                }
            }
        }
    }
    
    // MARK: - Action Button
    @ViewBuilder
    private var actionButton: some View {
        if category == "Upcoming" && !isReserved {
            Button {
                showReservationAlert = true
            } label: {
                Text("Rezerve Et")
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(.orange)
                    .clipShape(Capsule())
            }
        } else if category == "Upcoming" && isReserved {
            Text("Rezerve Edildi")
                .font(.system(size: 10, weight: .semibold))
                .foregroundStyle(.green)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(.green.opacity(0.2))
                .clipShape(Capsule())
        } else if category == "Now playing" {
            Button {
                Task {
                    do {
                        try await cartVM.addToCart(movie: movie)
                        showBanner = true
                        bannerText = "Film sepete eklendi!"
                        bannerIsSuccess = true
                    } catch {
                        showBanner = true
                        bannerText = "Hata: \(error.localizedDescription)"
                        bannerIsSuccess = false
                    }
                }
            } label: {
                Text("Filmi Al")
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(.blue)
                    .clipShape(Capsule())
            }
        }
    }
    
    // MARK: - Helper Functions
    private var reservationKey: String {
        return "reserved_\(movie.id)"
    }
    
    private func loadReservationStatus() {
        isReserved = UserDefaults.standard.bool(forKey: reservationKey)
    }
    
    private func saveReservationStatus() {
        UserDefaults.standard.set(isReserved, forKey: reservationKey)
    }
}
