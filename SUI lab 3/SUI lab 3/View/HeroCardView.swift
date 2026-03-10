import SwiftUI

struct HeroCardView: View {
    let hero: HeroModel
    var body: some View {
        VStack(spacing: 16) {
            if let imageURL = hero.images.lg,
               let url = URL(string: imageURL) {
                AsyncImage(url: url) {phase in
                    if let image = phase.image {
                        image
                            .resizable()
                            .scaledToFit()
                    }
                    else { ProgressView() } }
                .frame(width: 200, height: 200)
                .clipped()
                .cornerRadius(20)
            }
            Text(hero.name)
                .font(.title)
                .fontWeight(.bold)
        }
                .padding()
                
    }
}
