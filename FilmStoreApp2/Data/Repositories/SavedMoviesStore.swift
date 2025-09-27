import Foundation

class SavedMoviesStore: ObservableObject {
    static let shared = SavedMoviesStore()
    
    @Published var savedMovies: [Movie] = []
    
    private init() {}
    
    func add(_ movie: Movie) {
        if !savedMovies.contains(where: { $0.id == movie.id }) {
            savedMovies.append(movie)
        }
    }
    
    func remove(_ movie: Movie) {
        savedMovies.removeAll { $0.id == movie.id }
    }
    
    func isSaved(_ movie: Movie) -> Bool {
        return savedMovies.contains { $0.id == movie.id }
    }
    
    func toggle(_ movie: Movie) {
        if isSaved(movie) {
            remove(movie)
        } else {
            add(movie)
        }
    }
}
