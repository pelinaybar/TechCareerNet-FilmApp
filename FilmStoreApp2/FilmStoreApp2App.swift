import SwiftUI

// MARK: - Ana Uygulama Yapısı
@main
struct FilmStoreApp2App: App {
    // MARK: - Durum Özellikleri
    @StateObject private var cartVM = CartViewModel(user: "pelin_aybar")
    @State private var selectedTab = 0
    
    // MARK: - Hesaplanan Özellikler
    var cartBadgeCount: Int {
        cartVM.grouped.reduce(0) { total, group in
            total + group.totalAmount
        }
    }
    
    // MARK: - Ana Görünüm
    var body: some Scene {
        WindowGroup {
            TabView(selection: $selectedTab) {
                // MARK: - Filmler Sekmesi
                NavigationStack { 
                    MoviesView(selectedTab: $selectedTab)
                        .navigationDestination(for: Movie.self) { movie in
                            MovieDetailView(movie: movie, currentUser: "pelin_aybar")
                        }
                }
                .tabItem { 
                    VStack {
                        Image(systemName: "film")
                        Text("Filmler")
                    }
                }
                .tag(0)
                
                // MARK: - Arama Sekmesi
                NavigationStack { 
                    SearchView()
                        .navigationDestination(for: Movie.self) { movie in
                            MovieDetailView(movie: movie, currentUser: "pelin_aybar")
                        }
                }
                .tabItem { 
                    VStack {
                        Image(systemName: "magnifyingglass")
                        Text("Arama")
                    }
                }
                .tag(1)
                
                // MARK: - Sepet Sekmesi
                NavigationStack { 
                    CartView()
                        .navigationDestination(for: Movie.self) { movie in
                            MovieDetailView(movie: movie, currentUser: "pelin_aybar")
                        }
                }
                .tabItem { 
                    VStack {
                        Image(systemName: "cart")
                        Text("Sepet")
                    }
                }
                .badge(cartBadgeCount > 0 ? cartBadgeCount : 0)
                .tag(2)
                
                // MARK: - İzleme Listesi Sekmesi
                NavigationStack { 
                    PurchasedMoviesView()
                        .navigationDestination(for: Movie.self) { movie in
                            MoviePlayerView(movie: movie)
                        }
                }
                .tabItem { 
                    VStack {
                        Image(systemName: "play.rectangle")
                        Text("İzleme Listesi")
                    }
                }
                .tag(3)
                
                // MARK: - Profil Sekmesi
                NavigationStack { 
                    ProfileView()
                        .navigationDestination(for: Movie.self) { movie in
                            MovieDetailView(movie: movie, currentUser: "pelin_aybar")
                        }
                }
                .tabItem { 
                    VStack {
                        Image(systemName: "person")
                        Text("Profil")
                    }
                }
                .tag(4)
            }
            .environmentObject(cartVM)
            .tint(.netflixRed)
            .onAppear {
                // MARK: - Tab Bar Görünüm Yapılandırması
                let appearance = UITabBarAppearance()
                appearance.configureWithOpaqueBackground()
                appearance.backgroundColor = UIColor.black
                appearance.stackedLayoutAppearance.selected.iconColor = UIColor(Color.netflixRed)
                appearance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor(Color.netflixRed)]
                UITabBar.appearance().standardAppearance = appearance
                if #available(iOS 15.0, *) {
                    UITabBar.appearance().scrollEdgeAppearance = appearance
                }
            }
        }
    }
}