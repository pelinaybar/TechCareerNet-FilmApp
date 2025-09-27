import SwiftUI

// MARK: - Film Oynatıcı Kontrolleri
struct MoviePlayerControls: View {
    let movie: Movie
    @Binding var isPlaying: Bool
    let onPlayPause: () -> Void
    let onSeekForward: () -> Void
    let onSeekBackward: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            // Play/Pause button
            Button {
                onPlayPause()
            } label: {
                Image(systemName: isPlaying ? "pause.circle.fill" : "play.circle.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(.white)
            }
            
            // Seek controls
            HStack(spacing: 40) {
                Button {
                    onSeekBackward()
                } label: {
                    Image(systemName: "gobackward.10")
                        .font(.system(size: 30))
                        .foregroundStyle(.white)
                }
                
                Button {
                    onSeekForward()
                } label: {
                    Image(systemName: "goforward.10")
                        .font(.system(size: 30))
                        .foregroundStyle(.white)
                }
            }
            
            // Movie info
            VStack(spacing: 8) {
                Text(movie.name)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                
                HStack(spacing: 16) {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundStyle(.yellow)
                        Text(String(format: "%.1f", movie.rating))
                            .foregroundStyle(.white.opacity(0.8))
                    }
                    
                    Text("\(movie.year)")
                        .foregroundStyle(.white.opacity(0.8))
                    
                    Text(movie.category)
                        .foregroundStyle(.white.opacity(0.8))
                }
                .font(.system(size: 14))
            }
        }
        .padding(.horizontal, 40)
        .padding(.bottom, 50)
    }
}
