import Foundation
import SwiftUI
import Combine
@MainActor
class HeroViewModel: ObservableObject {
    let heroService = HeroService()
    @Published var hero: HeroModel?
    @Published var isLoading = false
    @Published var errorMessage = ""

    func fetchRandomHero() {
        let randomID = Int.random(in: 1...731)
        Task {
            isLoading = true
            errorMessage = ""
            do {
                hero = try await heroService.fetchHero(with: randomID)
            } catch {
                errorMessage = "Failed to fetch hero. Please try again later."
            }
            isLoading = false
            
        }
    }
    
}
