import Foundation
import SwiftData

// Store data even after closing app
@Model
final class MusicItem
{
    var id: UUID
    var title: String
    var artist: String
    
    // Album or individual song
    var itemType: String
    
    var genre: String
    var releaseYear: Int?
    var rating: Int
    
    // Review and AI description
    var review: String
    var mood: String
    
    var isFavorite: Bool
    var dateAdded: Date
    
    
    init(title: String,
         artist: String,
         itemType: String,
         genre: String,
         releaseYear: Int? = nil,
         rating: Int = 0,
         review: String = "",
         mood: String = "",
         isFavorite: Bool = false)
    {
        self.id = UUID()
        self.title = title
        self.artist = artist
        self.itemType = itemType
        self.genre = genre
        self.releaseYear = releaseYear
        self.rating = rating
        self.review = review
        self.mood = mood
        self.isFavorite = isFavorite
        self.dateAdded = Date()
    }
}
