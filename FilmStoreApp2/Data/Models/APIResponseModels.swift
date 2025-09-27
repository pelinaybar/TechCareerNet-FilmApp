import Foundation

// MARK: - API Yanıt Modelleri

// CRUD işlemleri için genel yanıt
struct CRUDResponse: Codable {
    let success: Int?
    let message: String?
}

// Film listesi yanıtı
struct MoviesResponse: Codable {
    let movies: [Movie]
}

// Sepet yanıtı
struct CartResponse: Codable {
    let cart: [CartItem]?
    let movie_cart: [CartItem]?
}

// Basit mesaj yanıtı
struct SimpleMessageResponse: Codable {
    let success: Int?
    let message: String?
}
