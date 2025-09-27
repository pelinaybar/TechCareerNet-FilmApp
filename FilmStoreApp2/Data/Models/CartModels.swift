import Foundation

// MARK: - Sepet Öğesi Modeli
struct CartItem: Codable, Identifiable {
    let cartId: String
    let name: String
    let image: String?
    let price: Int
    let category: String?
    let rating: Double?
    let year: Int?
    let director: String?
    let description: String?
    let orderAmount: Int
    let userName: String
    
    var id: String { cartId }
    
    // Manuel başlatıcı
    init(cartId: String, name: String, image: String?, price: Int, category: String?, rating: Double?, year: Int?, director: String?, description: String?, orderAmount: Int, userName: String) {
        self.cartId = cartId
        self.name = name
        self.image = image
        self.price = price
        self.category = category
        self.rating = rating
        self.year = year
        self.director = director
        self.description = description
        self.orderAmount = orderAmount
        self.userName = userName
    }
    
    // Esnek API yanıtları için özel decoder
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // Yardımcı fonksiyon: Int'i çeşitli tiplerden decode et
        func decodeInt(for key: CodingKeys) -> Int? {
            if let intValue = try? container.decode(Int.self, forKey: key) {
                return intValue
            } else if let stringValue = try? container.decode(String.self, forKey: key),
                      let intFromString = Int(stringValue) {
                return intFromString
            } else if let doubleValue = try? container.decode(Double.self, forKey: key) {
                return Int(doubleValue)
            }
            return nil
        }
        
        // Yardımcı fonksiyon: Double'ı çeşitli tiplerden decode et
        func decodeDouble(for key: CodingKeys) -> Double? {
            if let doubleValue = try? container.decode(Double.self, forKey: key) {
                return doubleValue
            } else if let intValue = try? container.decode(Int.self, forKey: key) {
                return Double(intValue)
            } else if let stringValue = try? container.decode(String.self, forKey: key),
                      let doubleFromString = Double(stringValue) {
                return doubleFromString
            }
            return nil
        }
        
        // Yardımcı fonksiyon: String'i çeşitli tiplerden decode et
        func decodeString(for key: CodingKeys) -> String? {
            if let stringValue = try? container.decode(String.self, forKey: key) {
                return stringValue
            } else if let intValue = try? container.decode(Int.self, forKey: key) {
                return String(intValue)
            } else if let doubleValue = try? container.decode(Double.self, forKey: key) {
                return String(doubleValue)
            }
            return nil
        }
        
        self.cartId = try decodeString(for: .cartId) ?? ""
        self.name = try container.decode(String.self, forKey: .name)
        self.image = try? container.decode(String.self, forKey: .image)
        self.price = try container.decode(Int.self, forKey: .price)
        self.category = try? container.decode(String.self, forKey: .category)
        self.rating = try? decodeDouble(for: .rating)
        self.year = try? decodeInt(for: .year)
        self.director = try? container.decode(String.self, forKey: .director)
        self.description = try? container.decode(String.self, forKey: .description)
        self.orderAmount = try container.decode(Int.self, forKey: .orderAmount)
        self.userName = try container.decode(String.self, forKey: .userName)
    }
    
    private enum CodingKeys: String, CodingKey {
        case cartId
        case name
        case image
        case price
        case category
        case rating
        case year
        case director
        case description
        case orderAmount
        case userName
    }
}

// MARK: - Sepet Grubu Modeli
struct CartGroup: Identifiable, Hashable {
    let name: String
    let image: String?
    let price: Int
    let category: String?
    let rating: Double?
    let year: Int?
    let director: String?
    let description: String?
    var cartIds: [String]
    var totalAmount: Int
    
    var id: String { name }
    
    // Manuel başlatıcı
    init(name: String, image: String?, price: Int, category: String?, rating: Double?, year: Int?, director: String?, description: String?, cartIds: [String], totalAmount: Int) {
        self.name = name
        self.image = image
        self.price = price
        self.category = category
        self.rating = rating
        self.year = year
        self.director = director
        self.description = description
        self.cartIds = cartIds
        self.totalAmount = totalAmount
    }
}
