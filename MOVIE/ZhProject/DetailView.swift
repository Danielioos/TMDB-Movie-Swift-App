//
//  DetailView.swift
//  ZhProject
//
//  Created by Gombár Dániel on 2026. 12. 08..
//

import SwiftUI

struct DetailView: View {
    var topRatedShows: Rated
    var body: some View {
        List{
            Section{
                AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500/\(topRatedShows.posterPath ?? "")")){ img in
                    img.image?
                        .resizable()
                        .scaledToFit()
                        .frame(width: 160, height: 200)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                }
                Text(topRatedShows.name ?? "Nincs adat")
                    .font(.title)
                    .bold()
                Text(topRatedShows.originalName ?? "Nincs adat")
                    .bold()
                Text(topRatedShows.firstAirDate ?? "Nincs adat")
                    .bold()
                Text("Értékelés: \(String(format: "%.1f", topRatedShows.voteAverage ?? "")) / 10")
                    .bold()
            }
        Section{
            Text(topRatedShows.overview ?? "Nincs adat")
                .bold()
            }
        }
        .navigationTitle(topRatedShows.name ?? "")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    DetailView(topRatedShows: Rated(name: "Teszt"))
}
