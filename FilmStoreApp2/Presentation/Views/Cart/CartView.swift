import SwiftUI

// MARK: - Sepet Görünümü
struct CartView: View {
    // MARK: - Ortam Nesneleri
    @EnvironmentObject private var vm: CartViewModel
    
    // MARK: - Durum Özellikleri
    @State private var showPayment = false

    // MARK: - Ana Görünüm
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            if vm.isLoading {
                CartLoadingView()
            } else if let err = vm.errorMessage {
                CartErrorView(errorMessage: err)
            } else if vm.items.isEmpty {
                CartEmptyView()
            } else {
                VStack(spacing: 0) {
                    CartHeader(
                        totalPrice: vm.totalPrice,
                        selectedCount: vm.selectedGroupIds.count,
                        onSelectAll: { vm.selectAll() },
                        onClearSelection: { vm.clearSelection() }
                    )
                    
                    // Sepet içeriği
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(vm.grouped) { group in
                                CartItemRow(group: group, vm: vm)
                            }
                        }
                        .padding()
                    }
                    
                    CartFooter(
                        totalPrice: vm.totalPrice,
                        selectedCount: vm.selectedGroupIds.count,
                        onPayment: { showPayment = true },
                        onRemoveSelected: {
                            Task {
                                await vm.removeSelectedItems()
                            }
                        }
                    )
                }
            }
        }
        .navigationTitle("Sepet")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await vm.load()
        }
        .sheet(isPresented: $showPayment) {
            PaymentSheet(isPresented: $showPayment, totalAmount: Double(vm.totalPrice)) {
                // Ödeme tamamlandı - seçili öğeleri sepetten kaldır
                Task {
                    await vm.processPayment()
                }
            }
        }
    }
    
}
