import SwiftUI

// MARK: - Bölüm Başlığı Bileşeni
struct SectionHeader: View {
    // MARK: - Özellikler
    let title: String
    var trailing: AnyView? = nil
    
    // MARK: - Ana Görünüm
    var body: some View {
        HStack {
            Text(title).font(.largeTitle.bold())
            Spacer()
            trailing
        }
        .padding(.horizontal)
    }
}
