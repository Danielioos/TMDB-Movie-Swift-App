//
//  ShowItem.swift
//  ZhProject
//
//  Created by Gombár Dániel on 2026. 12. 08..
//

import SwiftUI

struct ShowItem: View {
    var topRatedShows : Rated
    var body: some View {
        HStack{
            AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500/\(topRatedShows.posterPath ?? "")")){ img in
                img.image?
                .resizable()
                .scaledToFill()
                .frame(width: 67, height: 90)
                .clipShape(RoundedRectangle(cornerRadius: 20))
            }
            VStack(alignment: .leading){
                Text(topRatedShows.name ?? "Nincs adat")
                    .font(.title2)
                    .bold()
                    .foregroundStyle(.blue)
                Text(topRatedShows.firstAirDate ?? "Nincs adat")
                    .bold()
            }
        }
    }
}


/*
#Preview {
    ShowItem()
}
*/
