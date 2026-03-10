//
//  ContentView.swift
//  SUI lab2
//
//  Created by Ulykbek Bulgankhan on 21.02.2026.
//

import SwiftUI

struct ContentView: View {

    struct FavoriteItem: Identifiable {
        let id = UUID()
        let title: String
        let subtitle: String
        let emoji: String
    }
    @State private var detective: [FavoriteItem] = [
        FavoriteItem(title: "Zodiac", subtitle: "2007  David Fincher", emoji: "🕵️‍♂️"),
        FavoriteItem(title: "Se7en", subtitle: "1995  David Fincher", emoji: "🔍"),
        FavoriteItem(title: "Gone Girl", subtitle: "2014  David Fincher", emoji: "🧩"),
        FavoriteItem(title: "Prisoners", subtitle: "2013  Denis Villeneuve", emoji: "🚔"),
        FavoriteItem(title: "Chinatown", subtitle: "1974  Roman Polanski", emoji: "🌆"),
        FavoriteItem(title: "Memories of Murder", subtitle: "2003  Bong Joon-ho", emoji: "🧠"),
        FavoriteItem(title: "The Girl with the Dragon Tattoo", subtitle: "2011  David Fincher", emoji: "🐉"),
        FavoriteItem(title: "Knives Out", subtitle: "2019  Rian Johnson", emoji: "🔪"),
        FavoriteItem(title: "The Silence of the Lambs", subtitle: "1991  Jonathan Demme", emoji: "🦋"),
        FavoriteItem(title: "The Nice Guys", subtitle: "2016  Shane Black", emoji: "🕶️")
    ]

    @State private var romance: [FavoriteItem] = [
        FavoriteItem(title: "Before Sunrise", subtitle: "1995  Richard Linklater", emoji: "🌅"),
        FavoriteItem(title: "Before Sunset", subtitle: "2004  Richard Linklater", emoji: "🌇"),
        FavoriteItem(title: "La La Land", subtitle: "2016  Damien Chazelle", emoji: "🎶"),
        FavoriteItem(title: "Her", subtitle: "2013  Spike Jonze", emoji: "💬"),
        FavoriteItem(title: "Pride & Prejudice", subtitle: "2005  Joe Wright", emoji: "💌"),
        FavoriteItem(title: "Titanic", subtitle: "1997  James Cameron", emoji: "🚢"),
        FavoriteItem(title: "Notting Hill", subtitle: "1999  Roger Michell", emoji: "📸"),
        FavoriteItem(title: "Eternal Sunshine", subtitle: "2004  Michel Gondry", emoji: "🧠"),
        FavoriteItem(title: "The Notebook", subtitle: "2004  Nick Cassavetes", emoji: "📓"),
        FavoriteItem(title: "Crazy Rich Asians", subtitle: "2018  Jon M. Chu", emoji: "💎")
    ]

    @State private var drama: [FavoriteItem] = [
        FavoriteItem(title: "Yi Yi", subtitle: "2000  Edward Yang", emoji: "👨‍👩‍👧‍👦"),
        FavoriteItem(title: "Parasite", subtitle: "2019  Bong Joon-ho", emoji: "🏠"),
        FavoriteItem(title: "The Shawshank Redemption", subtitle: "1994  Frank Darabont", emoji: "🔓"),
        FavoriteItem(title: "Whiplash", subtitle: "2014  Damien Chazelle", emoji: "🥁"),
        FavoriteItem(title: "The Godfather", subtitle: "1972  Francis Ford Coppola", emoji: "🍝"),
        FavoriteItem(title: "12 Angry Men", subtitle: "1957  Sidney Lumet", emoji: "⚖️"),
        FavoriteItem(title: "Manchester by the Sea", subtitle: "2016  Kenneth Lonergan", emoji: "🌊"),
        FavoriteItem(title: "The Pianist", subtitle: "2002  Roman Polanski", emoji: "🎹"),
        FavoriteItem(title: "A Beautiful Mind", subtitle: "2001  Ron Howard", emoji: "♟️"),
        FavoriteItem(title: "The Green Mile", subtitle: "1999  Frank Darabont", emoji: "💡")
    ]

    @State private var horror: [FavoriteItem] = [
        FavoriteItem(title: "Psycho", subtitle: "1960  Alfred Hitchcock", emoji: "🛁"),
        FavoriteItem(title: "The Shining", subtitle: "1980  Stanley Kubrick", emoji: "🪓"),
        FavoriteItem(title: "Hereditary", subtitle: "2018  Ari Aster", emoji: "🕯️"),
        FavoriteItem(title: "Get Out", subtitle: "2017  Jordan Peele", emoji: "🚪"),
        FavoriteItem(title: "The Conjuring", subtitle: "2013  James Wan", emoji: "👻"),
        FavoriteItem(title: "A Nightmare on Elm Street", subtitle: "1984  Wes Craven", emoji: "😴"),
        FavoriteItem(title: "The Exorcist", subtitle: "1973  William Friedkin", emoji: "✝️"),
        FavoriteItem(title: "Misery", subtitle: "1990  Rob Reiner", emoji: "🪡"),
        FavoriteItem(title: "It Follows", subtitle: "2014  David R. Mitchell", emoji: "👣"),
        FavoriteItem(title: "The Ring", subtitle: "2002  Gore Verbinski", emoji: "📼")
    ]

    private var totalCount: Int {
        detective.count + romance.count + drama.count + horror.count
    }

    var body: some View {
            List {
                Section("Detective") {
                    ForEach(detective) { item in
                        FavoriteRow(item: item)}}
                   
                Section("Romance") {
                    ForEach(romance) { item in
                        FavoriteRow(item: item)}}
                
                Section("Drama") {
                    ForEach(drama) { item in
                        FavoriteRow(item: item)}}
                   
                Section("Horror") {
                    ForEach(horror) { item in
                        FavoriteRow(item: item)}}
                    
                Text("Total items: \(totalCount)")
                    .foregroundStyle(.secondary)
            }
        }
    
    private struct FavoriteRow: View {
        let item: FavoriteItem

        var body: some View {
            HStack(spacing: 12) {
                Text(item.emoji)
                    .font(.title2)
                
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(item.title)
                        .font(.headline)
                    Text(item.subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Spacer()
            }
            .padding(.vertical, 6)
        }
    }
}

#Preview {
    ContentView()
}

