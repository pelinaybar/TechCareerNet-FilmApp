import Foundation

// MARK: - API Hata Türleri
enum APIError: Error {
    case badURL
    case requestFailed
    case decoding(String)
    case server(String)
}

// MARK: - API İstemcisi
final class APIClient {
    // MARK: - Tekil Nesne
    static let shared = APIClient()
    private init() {}

    // MARK: - Özellikler
    private let base = "http://kasimadalan.pe.hu/movies"
    private let session = URLSession(configuration: .default)
    private let postProxyPrefix = "https://cors.bridged.cc/"

    // MARK: - İstek Oluşturucu
    private func request(_ path: String,
                         method: String = "GET",
                         form: [String: String]? = nil) throws -> URLRequest {
        guard let url = URL(string: base + "/" + path) else { throw APIError.badURL }
        var req = URLRequest(url: url)
        req.httpMethod = method
        if let form {
            req.setValue("application/x-www-form-urlencoded; charset=utf-8", forHTTPHeaderField: "Content-Type")
            let body = form.map { "\($0.key)=\($0.value.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")" }
                           .joined(separator: "&")
            req.httpBody = body.data(using: .utf8)
        }
        return req
    }

    // MARK: - Yardımcı Metodlar
    /// Veri boş veya sadece boşluk/satır sonu içeriyorsa true döner
    private func isEmpty(_ data: Data) -> Bool {
        if data.isEmpty { return true }
        // Sadece boşluk/satır sonu olup olmadığını kontrol et
        if let s = String(data: data, encoding: .utf8) {
            return s.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        }
        return false
    }

    // MARK: - Ağ İsteği İşleyicisi
    private func send<T: Decodable>(_ req: URLRequest, as: T.Type) async throws -> T {
        let (data, resp) = try await session.data(for: req)
        guard let httpResp = resp as? HTTPURLResponse else { throw APIError.requestFailed }
        
        if httpResp.statusCode >= 400 {
            throw APIError.server("HTTP \(httpResp.statusCode)")
        }
        
        if isEmpty(data) {
            throw APIError.decoding("Empty response")
        }
        
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            let raw = String(data: data, encoding: .utf8) ?? "nil"
            print("⛔️ DECODING FAILED")
            print("URL:", req.url?.absoluteString ?? "nil")
            print("TYPE:", T.self)
            print("ERROR:", error)
            print("RAW JSON:", raw)
            throw APIError.decoding("\(error)")
        }
    }

    // MARK: - API Uç Noktaları
    
    // GET tüm filmler
    func getAllMovies() async throws -> [Movie] {
        let req = try request("getAllMovies.php")
        let res: MoviesResponse = try await send(req, as: MoviesResponse.self)
        print("DEBUG: API'den \(res.movies.count) film geldi")
        for (index, movie) in res.movies.enumerated() {
            print("DEBUG: Film \(index + 1): \(movie.name) - Kategori: \(movie.category)")
        }
        return res.movies
    }
    
    // POST filmi sepete ekle
    func insertMovieToCart(movie: Movie, orderAmount: Int, userName: String) async throws {
        let form: [String: String] = [
            "movieId": movie.id,
            "orderAmount": String(orderAmount),
            "userName": userName,
            "name": movie.name,
            "image": movie.image,
            "price": String(movie.price),
            "category": movie.category,
            "rating": String(movie.rating),
            "year": String(movie.year),
            "director": movie.director,
            "description": movie.description
        ]
        let req = try request("insertMovie.php", method: "POST", form: form)
        let _: SimpleMessageResponse = try await send(req, as: SimpleMessageResponse.self)
    }
    
    // POST kullanıcının sepetini getir
    func getCart(userName: String) async throws -> [CartItem] {
        let req = try request("getMovieCart.php", method: "POST", form: ["userName": userName])
        do {
            let res: CartResponse = try await send(req, as: CartResponse.self)
            print("DEBUG getCart response - movie_cart: \(res.movie_cart?.count ?? 0), cart: \(res.cart?.count ?? 0)")
            // API dokümantasyonuna göre movie_cart field'ı kullanılıyor
            let result = res.movie_cart ?? res.cart ?? []
            print("DEBUG getCart returning \(result.count) items")
            return result
        } catch APIError.decoding(let msg) {
            print("WARN getCart decoding:", msg)
            return []
        }
    }
    
    // POST filmi sepetten sil
    func deleteFromCart(cartId: Int, userName: String) async throws {
        let form: [String: String] = [
            "cartId": String(cartId),
            "userName": userName
        ]
        let req = try request("deleteMovie.php", method: "POST", form: form)
        let _: SimpleMessageResponse = try await send(req, as: SimpleMessageResponse.self)
    }
}