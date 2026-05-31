//
//  FavoritesView.swift
//  Favorites
//
//  Created by Lia Manning on 5/31/26.
//


import SwiftUI

struct FavoritesView: View {
    
    @EnvironmentObject var favorites: FavoritesViewModel
//    @Binding var searchText: String
    
    var body: some View {
        
        // Text("Favorites")
        
        let favoritedBooks = favorites.books.filter { $0.isFavorite }
        let favoritedHobbies = favorites.hobbies.filter { $0.isFavorite }
        let favoritedCities = favorites.cities.filter { $0.isFavorite }
        
        
        List {
            Section("Cities") {
                ForEach(favoritedCities) { city in
                    CityCardView(city: city, cardHeight: 100)
                }
            }
            Section("Hobbies") {
                ForEach(favoritedHobbies) { hobby in
                    HobbyRowView(hobby: hobby)
                }
            }
            Section("Books") {
                ForEach(favoritedBooks) { book in
                    BookRowView(book: book)
                }
            }
        }
        
    }
}

#Preview {
    FavoritesView().environmentObject(FavoritesViewModel())
}
