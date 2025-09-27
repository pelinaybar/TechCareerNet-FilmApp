import SwiftUI

// MARK: - Satın Alınan Filmler Görünümü
struct PurchasedMoviesView: View {
    // MARK: - Durum Nesneleri
    @StateObject private var vm = PurchasedMoviesViewModel()
    @StateObject private var purchasedStore = PurchasedMoviesStore.shared
    
    // MARK: - Ana Görünüm
    var body: some View {
        ZStack {
            // Dark background
            Color.black.ignoresSafeArea()
            
            if vm.isLoading {
                PurchasedMoviesLoadingView()
            } else if purchasedStore.purchasedMovies.isEmpty {
                PurchasedMoviesEmptyView()
            } else {
                PurchasedMoviesGrid(movies: purchasedStore.purchasedMovies)
            }
        }
        .navigationBarHidden(true)
        .overlay(alignment: .top) {
            // Custom navigation bar
            customNavigationBar
        }
        .task {
            await vm.loadPurchasedMovies()
        }
    }
    
    // MARK: - Custom Navigation Bar
    private var customNavigationBar: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Watch List")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.white)
                
                Text("\(purchasedStore.purchasedMovies.count) film")
                    .font(.system(size: 14))
                    .foregroundStyle(.white.opacity(0.7))
            }
            
            Spacer()
            
            Button {
                // Refresh action
                Task {
                    await vm.loadPurchasedMovies()
                }
            } label: {
                Image(systemName: "arrow.clockwise")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(12)
                    .background(.white.opacity(0.1))
                    .clipShape(Circle())
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 10)
    }
}

