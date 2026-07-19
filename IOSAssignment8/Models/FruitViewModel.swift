//
//  RecipeViewModel.swift
//  IOSAssignment8
//
//  Created by Kyle Burk on 2026-07-17.
//

import Foundation
import Combine


// ViewModel responsible for managing fruit data between the Firebase service
// and the SwiftUI views.
// ObservableObject allows SwiftUI views to automatically update when published
// properties change.
// @MainActor ensures all UI-related updates happen on the main thread.
@MainActor
class FruitViewModel: ObservableObject {
    
    // Published array of fruits retrieved from Firestore.
    // Any SwiftUI view observing this ViewModel will automatically refresh
    // when this array changes.
    @Published var fruits: [FruitModelDb] = []
    
    
    // Service object responsible for communicating with Firebase
    // and retrieving fruit data.
    private let fruitService = FruitService()
    
    
    // Loads fruit data asynchronously from Firebase.
    // Uses async/await because fetching data requires waiting for a network response.
    func loadFruit() async {
        
        do {
            // Calls the FruitService to fetch fruit documents from Firestore.
            // Once the data is returned, it updates the published fruits array.
            fruits = try await fruitService.fetchFruitDb()
            
        } catch {
            // Handles any errors that occur while fetching data.
            // Currently prints the error to the console for debugging.
            print(error)
        }
    }
}
