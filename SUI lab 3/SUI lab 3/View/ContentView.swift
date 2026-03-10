import SwiftUI
struct ContentView: View {
    @StateObject var viewModel = HeroViewModel()
    var body: some View {
        VStack{
            if viewModel.isLoading {
                ProgressView() }
            if let hero = viewModel.hero {
              HeroCardView(hero: hero)
                AppearanceCardView(hero: hero)
                VStack(alignment: .leading, spacing: 12) {
                    Text("Details")
                        .font(.headline)
                    DetailView(title: "intelligence", value: hero.powerstats.intelligence ?? 0)
                    DetailView(title: "strength", value: hero.powerstats.strength ?? 0)
                    DetailView(title: "speed", value: hero.powerstats.speed ?? 0)
                    DetailView(title: "durability", value: hero.powerstats.durability ?? 0)
                    DetailView(title: "power", value: hero.powerstats.power ?? 0)
                    DetailView(title: "combat", value: hero.powerstats.combat ?? 0)


                    
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(20)
                
            }
            Button("Randomize") {
                viewModel.fetchRandomHero()
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(14)
            
        }
        .onAppear() {
            viewModel.fetchRandomHero()
        }
    }
    }
#Preview {
            ContentView()
        }

