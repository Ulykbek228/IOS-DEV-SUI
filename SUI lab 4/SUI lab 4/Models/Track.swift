import Foundation

struct Track: Identifiable, Codable {
    let trackId: Int
    let trackName: String
    let artistName: String
    let collectionName: String?
    let trackNumber: Int?
    let trackTimeMillis: Int?
    let previewUrl: String?
    let artworkUrl100: String?
    var id: Int {
        trackId
    }
}
struct MusicResponse<T: Codable>: Codable {
    let resultCount: Int
    let results: [T]
}
