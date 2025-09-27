# FilmStoreApp2 - Clean Architecture & MVVM

## 📁 Klasör Yapısı

```
FilmStoreApp2/
├── Domain/                          # İş mantığı katmanı
│   ├── Entities/                    # Veri modelleri
│   │   └── Models.swift            # Movie, User vb. entity'ler
│   ├── Repositories/               # Repository protokolleri
│   │   ├── MovieRepositoryProtocol.swift
│   │   └── MovieRepository.swift   # Eski implementasyon
│   └── UseCases/                   # İş mantığı use case'leri
│       ├── GetMoviesUseCase.swift
│       ├── AddToCartUseCase.swift
│       └── GetCartUseCase.swift
│
├── Data/                           # Veri katmanı
│   ├── Network/                    # API client'ları
│   │   └── APIClient.swift
│   └── Repositories/               # Repository implementasyonları
│       ├── MovieRepositoryImpl.swift
│       └── RecentStore.swift
│
├── Presentation/                   # Sunum katmanı (MVVM)
│   ├── Views/                      # SwiftUI View'ları
│   │   ├── MoviesView.swift
│   │   ├── MovieDetailView.swift
│   │   ├── CartView.swift
│   │   ├── SearchView.swift
│   │   ├── ProfileView.swift
│   │   └── AllMoviesView.swift
│   ├── ViewModels/                 # ViewModel'ler
│   │   ├── MoviesViewModel.swift
│   │   ├── MovieDetailViewModel.swift
│   │   └── CartViewModel.swift
│   ├── Components.swift            # Reusable UI bileşenleri
│   └── Styles.swift               # UI stilleri ve renkler
│
├── Infrastructure/                 # Altyapı katmanı
│   └── DI/                        # Dependency Injection
│       └── DependencyContainer.swift
│
└── FilmStoreApp2App.swift         # App entry point
```

## 🏗️ Mimari Prensipler

### 1. **Clean Architecture Katmanları**
- **Domain**: İş mantığı, entity'ler, use case'ler
- **Data**: Veri kaynakları, repository implementasyonları
- **Presentation**: UI, ViewModel'ler, View'lar
- **Infrastructure**: DI, konfigürasyon

### 2. **MVVM Pattern**
- **Model**: Domain/Entities içindeki veri modelleri
- **View**: Presentation/Views içindeki SwiftUI View'ları
- **ViewModel**: Presentation/ViewModels içindeki ViewModel'ler

### 3. **Dependency Inversion**
- Repository'ler protokol tabanlı
- Use case'ler repository'leri inject ediyor
- DI Container ile bağımlılık yönetimi

### 4. **Separation of Concerns**
- Her katman kendi sorumluluğuna odaklanıyor
- UI, iş mantığı ve veri erişimi ayrılmış
- Test edilebilir ve sürdürülebilir kod

## 🔄 Veri Akışı

```
View → ViewModel → UseCase → Repository → API/Data
```

1. **View** kullanıcı etkileşimlerini **ViewModel**'e iletir
2. **ViewModel** **UseCase**'leri çağırır
3. **UseCase** **Repository** protokolünü kullanır
4. **Repository** implementasyonu **API** veya **Data** katmanına erişir

## 📦 Dependency Injection

`DependencyContainer` ile tüm bağımlılıklar merkezi olarak yönetiliyor:

```swift
let container = DependencyContainer.shared
let viewModel = container.makeMoviesViewModel()
```

## 🎯 Avantajlar

- ✅ **Test Edilebilirlik**: Her katman izole test edilebilir
- ✅ **Sürdürülebilirlik**: Kod değişiklikleri lokalize
- ✅ **Ölçeklenebilirlik**: Yeni özellikler kolayca eklenebilir
- ✅ **Tekrar Kullanılabilirlik**: Use case'ler farklı UI'larda kullanılabilir
- ✅ **Bağımsızlık**: Katmanlar birbirinden bağımsız geliştirilebilir
