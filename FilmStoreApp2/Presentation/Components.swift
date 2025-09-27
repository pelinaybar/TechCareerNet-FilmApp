import SwiftUI

// MARK: - Ortak Bileşenler
// Bu dosya artık sadece import'lar için kullanılıyor
// Tüm component'ler ayrı dosyalara taşındı


// Basit toast banner (detay & cart'ta kullanışlı)
struct ToastBanner: View {
    let text: String
    let isSuccess: Bool
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: isSuccess ? "checkmark.circle.fill" : "xmark.octagon.fill")
                .foregroundStyle(isSuccess ? .green : .red)
            Text(text).font(.subheadline.weight(.semibold))
        }
        .padding(.horizontal, 14).padding(.vertical, 10)
        .background(RoundedRectangle(cornerRadius: 14).fill(.ultraThinMaterial))
        .shadow(color: .black.opacity(0.15), radius: 12, x: 0, y: 8)
    }
}

// MARK: - Reusable horizontal carousel
struct HorizontalCarousel<ItemView: View, Item: Identifiable & Hashable>: View {
    let title: String
    let items: [Item]
    let itemWidth: CGFloat
    let itemSpacing: CGFloat
    let content: (Item) -> ItemView

    init(title: String,
         items: [Item],
         itemWidth: CGFloat = 120,
         itemSpacing: CGFloat = 14,
         @ViewBuilder content: @escaping (Item) -> ItemView) {
        self.title = title
        self.items = items
        self.itemWidth = itemWidth
        self.itemSpacing = itemSpacing
        self.content = content
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title)
                    .font(.title3.weight(.bold))
                Spacer()
                Image(systemName: "chevron.right").foregroundStyle(.secondary)
            }
            .padding(.horizontal)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: itemSpacing) {
                    ForEach(items) { item in
                        content(item)
                            .frame(width: itemWidth)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}

// MARK: - Shimmer / Skeletons
struct Shimmer: ViewModifier {
    @State private var phase: CGFloat = -1
    func body(content: Content) -> some View {
        content
            .overlay(
                LinearGradient(gradient: Gradient(colors: [
                    .white.opacity(0.0),
                    .white.opacity(0.35),
                    .white.opacity(0.0)
                ]), startPoint: .topLeading, endPoint: .bottomTrailing)
                .rotationEffect(.degrees(15))
                .offset(x: phase * 200)
                .blendMode(.plusLighter)
            )
            .onAppear {
                withAnimation(.linear(duration: 1.2).repeatForever(autoreverses: false)) {
                    phase = 1
                }
            }
    }
}

extension View {
    func shimmer() -> some View { modifier(Shimmer()) }
}

struct SkeletonPoster: View {
    var width: CGFloat = 120
    var height: CGFloat = 170
    var body: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(Color.white.opacity(0.06))
            .frame(width: width, height: height)
            .shimmer()
    }
}

struct SkeletonRow: View {
    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.white.opacity(0.06))
                .frame(width: 60, height: 90)
                .shimmer()
            VStack(alignment: .leading, spacing: 6) {
                RoundedRectangle(cornerRadius: 6).fill(Color.white.opacity(0.08)).frame(width: 160, height: 14).shimmer()
                RoundedRectangle(cornerRadius: 6).fill(Color.white.opacity(0.06)).frame(width: 120, height: 12).shimmer()
                RoundedRectangle(cornerRadius: 6).fill(Color.white.opacity(0.06)).frame(width: 80, height: 12).shimmer()
            }
            Spacer()
        }
        .padding(10)
        .background(RoundedRectangle(cornerRadius: 14).fill(Color.white.opacity(0.04)))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.white.opacity(0.06), lineWidth: 1))
    }
}