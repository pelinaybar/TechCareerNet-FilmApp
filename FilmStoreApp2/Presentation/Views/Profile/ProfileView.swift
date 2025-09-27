import SwiftUI

// MARK: - Profil Görünümü
struct ProfileView: View {
    // MARK: - Durum Özellikleri
    @State private var notificationsOn = true
    @State private var downloadsOn = false
    @State private var showSavedMovies = false
    
    // MARK: - Durum Nesneleri
    @StateObject private var savedStore = SavedMoviesStore.shared

    // MARK: - Ana Görünüm
    var body: some View {
        ZStack {
            LinearGradient(colors: [.bgDeepTop, .bgDeepBottom],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()

            List {
                Section {
                    HStack(spacing: 12) {
                        Circle()
                            .fill(.ultraThinMaterial)
                            .frame(width: 56, height: 56)
                            .overlay(Image(systemName: "person.fill").foregroundStyle(.white))
                        VStack(alignment: .leading) {
                            Text("pelin_aybar").font(.headline)
                            Text("Premium Üyelik").font(.subheadline).foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 6)
                }

                Section("Kaydedilenler") {
                    Button {
                        showSavedMovies = true
                    } label: {
                        HStack {
                            Label("Kaydedilen Filmler", systemImage: "bookmark.fill")
                                .foregroundStyle(.primary)
                            Spacer()
                            Text("\(savedStore.savedMovies.count)")
                                .foregroundStyle(.secondary)
                            Image(systemName: "chevron.right")
                                .foregroundStyle(.secondary)
                                .font(.system(size: 12))
                        }
                    }
                }

                Section("Tercihler") {
                    Toggle("Bildirimler", isOn: $notificationsOn)
                    Toggle("İndirilenleri Wi‑Fi ile sınırla", isOn: $downloadsOn)
                }

                Section("Hakkında") {
                    HStack { Text("Sürüm"); Spacer(); Text("1.0").foregroundStyle(.secondary) }
                    Link(destination: URL(string: "https://example.com")!) {
                        Label("Gizlilik Politikası", systemImage: "hand.raised.fill")
                    }
                }

                Section {
                    Button(role: .destructive) { 
                        // Çıkış işlemi - haptic feedback
                        let impact = UIImpactFeedbackGenerator(style: .heavy)
                        impact.impactOccurred()
                    } label: {
                        Label("Çıkış Yap", systemImage: "rectangle.portrait.and.arrow.right")
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .listStyle(.insetGrouped)
        }
        .navigationTitle("Profil")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(.black.opacity(0.7), for: .navigationBar)
        .sheet(isPresented: $showSavedMovies) {
            SavedMoviesView()
        }
    }
}

#Preview {
    NavigationStack { ProfileView() }
}


