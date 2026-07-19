//
//  FruitService.swift
//  IOSAssignment8
//
//  Created by Kyle Burk on 2026-07-17.
//

import Foundation
import FirebaseFirestore

class FruitService {
    static let shared = FruitService()
    private let db = Firestore.firestore()
    
    func fetchFruits() async throws -> [FruitModel] {
        // Live API endpoint for all fruits
        guard let url = URL(string: "https://www.fruityvice.com/api/fruit/all") else {
            throw URLError(.badURL)
        }
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse, 200..<300 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode([FruitModel].self, from: data)
    }
    
    func fetchFruitDb() async throws -> [FruitModelDb] {

        let snapshot = try await db.collection("FruitNames").getDocuments()

        return snapshot.documents.compactMap { document in
            try? document.data(as: FruitModelDb.self)
        }
    }
    
    func addFruit(_ fruit: FruitModelDb) async throws {
        try db.collection("FruitNames").addDocument(from: fruit)
    }

    
}
