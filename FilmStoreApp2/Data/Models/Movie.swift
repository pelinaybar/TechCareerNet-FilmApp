import Foundation

// MARK: - Film Modeli
struct Movie: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let image: String
    let price: Int
    let category: String
    let rating: Double
    let year: Int
    let director: String
    let description: String
    
    // Manuel başlatıcı
    init(id: String, name: String, image: String, price: Int, category: String, rating: Double, year: Int, director: String, description: String) {
        self.id = id
        self.name = name
        self.image = image
        self.price = price
        self.category = category
        self.rating = rating
        self.year = year
        self.director = director
        self.description = description
    }
    
    // API'den gelen Int id'yi handle etmek için özel decoder
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // id'yi Int veya String olarak handle et
        if let intId = try? container.decode(Int.self, forKey: .id) {
            self.id = String(intId)
        } else {
            self.id = try container.decode(String.self, forKey: .id)
        }
        
        self.name = try container.decode(String.self, forKey: .name)
        self.image = try container.decode(String.self, forKey: .image)
        self.price = try container.decode(Int.self, forKey: .price)
        self.category = try container.decode(String.self, forKey: .category)
        self.rating = try container.decode(Double.self, forKey: .rating)
        self.year = try container.decode(Int.self, forKey: .year)
        self.director = try container.decode(String.self, forKey: .director)
        self.description = try container.decode(String.self, forKey: .description)
    }
    
    private enum CodingKeys: String, CodingKey {
        case id, name, image, price, category, rating, year, director, description
    }
}
