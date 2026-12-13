//
//  MovieClient.swift
//  ZhProject
//
//  Created by Gombár Dániel on 2026. 12. 08..
//

import Foundation
@Observable
class MovieClient{
    var topRatedShows: [Rated] = []
    
    enum NetworkError: Error{
        case ivalidURL
        case requestFailed(String)
    }
    
    func getTopRatedShows() async throws{
        guard let url = URL(string: "https://api.themoviedb.org/3/tv/top_rated?api_key=[IDE A KULCS]") else {
            throw NetworkError.ivalidURL
        }
        let(data,response) = try await URLSession.shared.data(from: url)
        
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw NetworkError.requestFailed("Sikertelen kapcsolat")
        }
        let randomvaltozo = try JSONDecoder().decode(Rateds.self, from: data)
        self.topRatedShows = randomvaltozo.results ?? []
    }
}
