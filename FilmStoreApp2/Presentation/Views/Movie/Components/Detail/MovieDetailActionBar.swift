import SwiftUI

// MARK: - Film Detay Aksiyon Bar Component'i
struct MovieDetailActionBar: View {
    let movie: Movie
    let movieCategory: String?
    let isReserved: Bool
    let showReservationAlert: Binding<Bool>
    @EnvironmentObject private var cartVM: CartViewModel
    @StateObject private var savedStore = SavedMoviesStore.shared
    @State private var showBanner = false
    @State private var bannerText = ""
    @State private var bannerIsSuccess = true
    
    var body: some View {
        VStack(spacing: 0) {
            // Kaydet butonu
            Button {
                if savedStore.savedMovies.contains(where: { $0.id == movie.id }) {
                    savedStore.remove(movie)
                    showBanner = true
                    bannerText = "Film kaydedilenlerden çıkarıldı"
                    bannerIsSuccess = false
                } else {
                    savedStore.add(movie)
                    showBanner = true
                    bannerText = "Film kaydedildi!"
                    bannerIsSuccess = true
                }
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: savedStore.savedMovies.contains(where: { $0.id == movie.id }) ? "bookmark.fill" : "bookmark")
                    Text(savedStore.savedMovies.contains(where: { $0.id == movie.id }) ? "Kaydedildi" : "Kaydet")
                        .font(.system(size: 16, weight: .semibold))
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(.white.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            
            // Ana aksiyon butonu
            if movieCategory == "Upcoming" && !isReserved {
                Button {
                    showReservationAlert.wrappedValue = true
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "calendar.badge.plus")
                        Text("Rezerve Et")
                            .font(.system(size: 18, weight: .bold))
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(.orange)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            } else if movieCategory == "Upcoming" && isReserved {
                HStack(spacing: 8) {
                    Image(systemName: "checkmark.circle.fill")
                    Text("Rezerve Edildi")
                        .font(.system(size: 18, weight: .bold))
                }
                .foregroundStyle(.green)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(.green.opacity(0.2))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            } else {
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
                    HStack(spacing: 8) {
                        Image(systemName: "cart.badge.plus")
                        Text("Sepete Ekle")
                            .font(.system(size: 18, weight: .bold))
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(.blue)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 20)
        .overlay(alignment: .top) {
            if showBanner {
                BannerView(
                    text: bannerText,
                    isSuccess: bannerIsSuccess,
                    showBanner: $showBanner
                )
            }
        }
    }
}

