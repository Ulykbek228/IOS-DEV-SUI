import Foundation

struct HeroService {
    let baseUrl = "https://akabab.github.io/superhero-api/api/id/"
    func makeHeroURL (for id: Int) -> URL? {
        let urlString = "\(baseUrl)\(id).json"
        return URL(string: urlString)
    }
    func fetchHero(with id: Int) async throws -> HeroModel {
    guard let Url = makeHeroURL(for: id) else {
        throw URLError(.badURL)
        }
        let (data, _) = try await URLSession.shared.data(from: Url)
        let hero = try JSONDecoder().decode(HeroModel.self, from: data)
        return hero
       }
    }
