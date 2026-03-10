//
//  ContentView.swift
//  SUI lab1
//
//  Created by Ulykbek Bulgankhan on 12.02.2026.
//

import SwiftUI
struct ContentView: View {
    private var movieImage: [UIImage] = [
        .movie1,
        .movie2,
        .movie3,
        .movie4,
        .movie5,
        .movie6,
        .movie7,
        .movie8,
        .movie9,
        .movie10,
    ]
    let movieNames: [String] = [
        "YiYi",
        "One flew over the cuccoos nest",
        "Prisoners",
        "Incendies",
        "Arrival",
        "12 angry man",
        "Psycho",
        "Misery",
        "Taxi driver",
        "Stalker"
    ]
    let movieDescriptions: [String] = [
        "A quiet family drama about growing up, drifting apart, and the small moments that shape a life.",
        "A rebellious outsider clashes with a psychiatric institution’s strict control in a fight for dignity and freedom.",
        "After two girls vanish, a father takes desperate measures while the truth grows darker by the hour.",
        "Twins uncover their mother’s past, following a trail of war, identity, and a devastating family secret.",
        "A linguist deciphers an alien language to prevent global conflict — and discovers time can be understood differently.",
        "Twelve jurors debate a verdict, and one man’s doubt exposes bias, logic, and what justice really requires.",
        "A stolen-money escape leads to a lonely motel and a chilling mystery that rewrites the rules of suspense.",
        "A famous author is trapped by his obsessed fan, who demands the story — and his life — follow her script.",
        "A lonely cab driver spirals through a decaying city, searching for meaning as violence and obsession take over.",
        "A guide leads two men into the Zone, where desire and fear collide in a haunting philosophical journey."
    ]
    
    let movieRating: [Int] = [
        5,
        5,
        3,
        4,
        4,
        5,
        4,
        3,
        2,
        5,
    ]
    @State private var currentIndex: Int = 0
    @State private var tapCount: Int = 0
    
    var body: some View {
            VStack(spacing: 18) {
                
                Image(uiImage: movieImage[currentIndex])
                    .resizable()
                    .scaledToFit()
                    .frame(height: 220)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                
                
                Text(movieNames[currentIndex])
                    .font(.title)
                    .bold()
                    .multilineTextAlignment(.center)
                
                
                Text(movieDescriptions[currentIndex])
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
            
                VStack(spacing: 6) {
                    Text("Movie Rating:")
                        .font(.title3)
                        Text(String(repeating: "⭐️", count: movieRating[currentIndex]))
                            .font(.title2)
                }

                Button {
                    currentIndex = Int.random(in: 0..<movieNames.count)
                    tapCount += 1
                } label: {
                    Text("Surprise Me!")
                        .font(.headline)}
                .buttonStyle(.borderedProminent)
                
                
                Text("Cards explored: \(tapCount)")
                    .bold()
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
    }
    #Preview {
    ContentView()
}
