//
//  ContentView.swift
//  ZhProject
//
//  Created by Gombár Dániel on 2026. 12. 08..
//

import SwiftUI

struct ContentView: View {
    @State var trendingPerson = MovieClient() 
    var body: some View {
        NavigationStack{
            List{
                ForEach(trendingPerson.topRatedShows, id: \.id){movie in
                    NavigationLink{
                        DetailView(topRatedShows: movie)
                    } label:{
                        ShowItem(topRatedShows: movie)
                    }
                }
            .navigationTitle("Top Rated")
            .padding()
            }
        }
        .task{
            do{
                try await trendingPerson.getTopRatedShows()
            }catch{
                print(error.localizedDescription)
            }
        }
    }
}
#Preview {
    ContentView()
}
