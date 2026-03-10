import Foundation

struct Album: Identifiable, Codable {
    let collectionId: Int
    let collectionName: String
    let artistName: String
    let artworkUrl100: String?
    let trackCount: Int?
    let releaseDate: String?
    var id: Int { collectionId }
}
    
