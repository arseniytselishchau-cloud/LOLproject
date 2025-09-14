//
//  RiotApi.swift
//  LOLProject
//
//  Created by Арсений Целищев on 29.08.2025.
//

import Foundation

class RiotAPI {
    private let apiKey = "RGAPI-c828ec3e-5ff7-49a7-93fa-4ac8c9e21cb6"
    private let baseUrl = "https://europe.api.riotgames.com"
    
    func fetchSummoner(byName name: String,bytag tag: String, completion: @escaping (Result<Summoner, Error>) -> Void) {
        
        let encodedName = name.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
        let encodedTag = tag.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
        
        guard let url = URL(string: baseUrl + EndPoint.getPuuid.rawValue + "/\(encodedName ?? name)/\(encodedTag ?? tag)?api_key=\(apiKey)") else {
            completion(.failure(NSError(domain: "Invalid URL", code: -1, userInfo: nil)))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                completion(.failure(NSError(domain: "Invalid response", code: -2, userInfo: nil)))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "No data", code: -3, userInfo: nil)))
                return
            }
            
            do {
                let summoner = try JSONDecoder().decode(Summoner.self, from: data)
                completion(.success(summoner))
            } catch {
                completion(.failure(error))
            }
        }
        
        task.resume() 
    }
}
