import SwiftUI
struct AppearanceCardView: View {
    let hero: HeroModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Appereance:")
                .font(.headline)
                .padding(.leading, 12)
            HStack(spacing:12) {
                VStack {
                    Text("Hair")
                        .font(.caption)
                        .foregroundColor(.gray)
                    Text(hero.appearance.hairColor ?? "Unknown")
                        .fontWeight(.bold)
                }
                .frame(maxWidth: .infinity)
                .padding()
                
                
                VStack {
                    Text("Eyes")
                        .font(.caption)
                        .foregroundColor(.gray)
                    Text(hero.appearance.eyeColor ?? "Unknown")
                        .fontWeight(.bold)
                }
                .frame(maxWidth: .infinity)
                .padding()
                
                
                VStack {
                    Text("Race")
                        .font(.caption)
                        .foregroundColor(.gray)
                    Text(hero.appearance.race ?? "Unknown")
                        .fontWeight(.bold)
                }
                .frame(maxWidth: .infinity)
                .padding()
               
            }
        }
    }
}
