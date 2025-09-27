import SwiftUI

// MARK: - Sepet Öğesi Satırı
struct CartItemRow: View {
    // MARK: - Özellikler
    let group: CartGroup
    let vm: CartViewModel
    
    // MARK: - Durum Özellikleri
    @State private var isSelected: Bool = false
    
    // MARK: - Ana Görünüm
    var body: some View {
        HStack(spacing: 16) {
            // Seçim checkbox'ı
            Button {
                vm.toggleSelection(for: group.id)
                isSelected.toggle()
            } label: {
                ZStack {
                    Circle()
                        .fill(isSelected ? .green : .clear)
                        .stroke(isSelected ? .green : .white.opacity(0.6), lineWidth: 2)
                        .frame(width: 28, height: 28)
                    
                    if isSelected {
                        Image(systemName: "checkmark")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundStyle(.white)
                    }
                }
            }
            
            // Film posteri
            AsyncImage(url: movieImageURL(group.image ?? "")) { img in
                img.resizable().scaledToFill()
            } placeholder: {
                Rectangle()
                    .fill(.white.opacity(0.1))
                    .overlay(
                        Image(systemName: "photo")
                            .font(.system(size: 24))
                            .foregroundStyle(.white.opacity(0.3))
                    )
            }
            .frame(width: 80, height: 120)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            
            // Film bilgileri
            VStack(alignment: .leading, spacing: 8) {
                Text(group.name)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                
                // Puan
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .font(.system(size: 12))
                        .foregroundStyle(.yellow)
                    Text(String(format: "%.1f", group.rating ?? 0.0))
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(.white)
                }
                
                // Tür ve yıl
                HStack(spacing: 8) {
                    Text(group.category ?? "Action")
                        .font(.system(size: 12))
                        .foregroundStyle(.white.opacity(0.7))
                    
                    Text("•")
                        .font(.system(size: 12))
                        .foregroundStyle(.white.opacity(0.5))
                    
                    Text("\(String(group.year ?? 2020))")
                        .font(.system(size: 12))
                        .foregroundStyle(.white.opacity(0.7))
                }
                
                // Miktar ve fiyat
                HStack {
                    // Adet artırma/azaltma
                    HStack(spacing: 8) {
                        Button {
                            // Adet azalt
                            if group.totalAmount > 1 {
                                Task {
                                    await vm.decreaseQuantity(for: group.id)
                                }
                            }
                        } label: {
                            Image(systemName: "minus.circle.fill")
                                .font(.system(size: 20))
                                .foregroundStyle(group.totalAmount > 1 ? .blue : .gray)
                        }
                        .disabled(group.totalAmount <= 1)
                        
                        Text("\(group.totalAmount)")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(.white)
                            .frame(minWidth: 20)
                        
                        Button {
                            // Adet artır
                            Task {
                                await vm.increaseQuantity(for: group.id)
                            }
                        } label: {
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 20))
                                .foregroundStyle(.blue)
                        }
                    }
                    
                    Spacer()
                    
                    // Fiyat
                    Text("₺\(group.price * group.totalAmount)")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(.white)
                }
            }
            
            Spacer()
        }
        .padding(.vertical, 8)
        .onAppear {
            isSelected = vm.selectedGroupIds.contains(group.id)
        }
        .onChange(of: vm.selectedGroupIds) { _ in
            isSelected = vm.selectedGroupIds.contains(group.id)
        }
        .onReceive(vm.$selectedGroupIds) { _ in
            isSelected = vm.selectedGroupIds.contains(group.id)
        }
    }
}
