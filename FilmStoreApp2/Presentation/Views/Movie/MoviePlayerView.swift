import SwiftUI
import AVKit

// MARK: - Film Oynatıcı Görünümü
struct MoviePlayerView: View {
    // MARK: - Özellikler
    let movie: Movie
    
    // MARK: - Ortam
    @Environment(\.dismiss) private var dismiss
    
    // MARK: - Durum Özellikleri
    @State private var isPlaying = false
    @State private var player: AVPlayer?
    
    // MARK: - Ana Görünüm
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Video player area
                if let player = player {
                    VideoPlayer(player: player)
                        .onAppear {
                            player.play()
                            isPlaying = true
                        }
                        .onDisappear {
                            player.pause()
                            isPlaying = false
                        }
                } else {
                    MoviePlayerLoadingView(movie: movie)
                }
                
                // Movie info overlay
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(movie.name)
                                .font(.system(size: 24, weight: .bold))
                                .foregroundStyle(.white)
                            
                            HStack(spacing: 12) {
                                Text("\(movie.year)")
                                    .font(.system(size: 16))
                                    .foregroundStyle(.white.opacity(0.8))
                                
                                Text("•")
                                    .font(.system(size: 16))
                                    .foregroundStyle(.white.opacity(0.6))
                                
                                Text(movie.category)
                                    .font(.system(size: 16))
                                    .foregroundStyle(.white.opacity(0.8))
                                
                                Text("•")
                                    .font(.system(size: 16))
                                    .foregroundStyle(.white.opacity(0.6))
                                
                                HStack(spacing: 4) {
                                    Image(systemName: "star.fill")
                                        .font(.system(size: 14))
                                        .foregroundStyle(.yellow)
                                    Text(String(format: "%.1f", movie.rating))
                                        .font(.system(size: 16))
                                        .foregroundStyle(.white.opacity(0.8))
                                }
                            }
                        }
                        
                        Spacer()
                        
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "xmark")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(.white)
                                .padding(12)
                                .background(.black.opacity(0.6))
                                .clipShape(Circle())
                        }
                    }
                    
                    Text(movie.description)
                        .font(.system(size: 16))
                        .foregroundStyle(.white.opacity(0.9))
                        .lineLimit(3)
                    
                    HStack(spacing: 16) {
                        Button {
                            // Play/Pause toggle
                            if isPlaying {
                                player?.pause()
                            } else {
                                player?.play()
                            }
                            isPlaying.toggle()
                        } label: {
                            HStack(spacing: 8) {
                                Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                                Text(isPlaying ? "Duraklat" : "Oynat")
                            }
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 12)
                            .background(.blue)
                            .clipShape(Capsule())
                        }
                        
                        Button {
                            // Share action
                        } label: {
                            HStack(spacing: 8) {
                                Image(systemName: "square.and.arrow.up")
                                Text("Paylaş")
                            }
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 12)
                            .background(.white.opacity(0.2))
                            .clipShape(Capsule())
                        }
                        
                        Spacer()
                    }
                }
                .padding(20)
                .background(
                    LinearGradient(
                        colors: [.clear, .black.opacity(0.8)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
            }
        }
        .navigationBarHidden(true)
        .onAppear {
            setupPlayer()
        }
        .onDisappear {
            player?.pause()
        }
    }
    
    private func setupPlayer() {
        // Demo için 10 saniyelik ortak video
        // Tüm filmler için aynı demo video oynatılacak
        let videoURL = URL(string: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4")!
        player = AVPlayer(url: videoURL)
        
        // Video 10 saniye sonra dursun
        DispatchQueue.main.asyncAfter(deadline: .now() + 10) {
            self.player?.pause()
            self.isPlaying = false
        }
    }
}
