import SwiftUI

// MARK: - Film Yorumlar Tab'ı
struct MovieReviewsTab: View {
    let movie: Movie
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                // Yorumlar başlığı
                VStack(alignment: .leading, spacing: 12) {
                    Text("Yorumlar")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(.white)
                    
                    Text("Bu film hakkındaki yorumları görüntüleyin")
                        .font(.system(size: 14))
                        .foregroundStyle(.white.opacity(0.7))
                }
                
                // Demo yorumlar
                VStack(spacing: 16) {
                    ReviewCard(
                        author: "Ahmet Yılmaz",
                        rating: 4.5,
                        comment: "Harika bir film! Görsel efektler muhteşem, hikaye çok etkileyici. Kesinlikle tavsiye ederim."
                    )
                    
                    ReviewCard(
                        author: "Elif Kaya",
                        rating: 5.0,
                        comment: "Bu film beni çok etkiledi. Oyuncuların performansı mükemmel, yönetmenlik harika. 10/10!"
                    )
                    
                    ReviewCard(
                        author: "Mehmet Demir",
                        rating: 3.5,
                        comment: "Güzel bir film ama biraz uzun geldi. Genel olarak beğendim ama bazı sahneler gereksizdi."
                    )
                }
                
                // Yorum ekleme bölümü
                VStack(alignment: .leading, spacing: 12) {
                    Text("Yorumunuzu Paylaşın")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(.white)
                    
                    VStack(spacing: 12) {
                        HStack {
                            Text("Puanınız:")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundStyle(.white)
                            
                            Spacer()
                            
                            HStack(spacing: 4) {
                                ForEach(1...5, id: \.self) { star in
                                    Image(systemName: "star.fill")
                                        .font(.system(size: 16))
                                        .foregroundStyle(.yellow)
                                }
                            }
                        }
                        
                        TextField("Yorumunuzu yazın...", text: .constant(""))
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .font(.system(size: 14))
                        
                        Button {
                            // Yorum ekleme işlemi
                        } label: {
                            Text("Yorum Gönder")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .background(.blue)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 100)
        }
    }
}
