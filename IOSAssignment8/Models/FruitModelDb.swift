//
//  FruitModelDb.swift
//  IOSAssignment8
//
//  Created by Kyle Burk on 2026-07-18.
//

import Foundation
import FirebaseFirestore

// A database model used for storing and retrieving fruit data from Firebase Firestore.
// Codable allows the model to be encoded and decoded when communicating with Firestore.
// Identifiable allows the model to work with SwiftUI lists and ForEach views.
struct FruitModelDb: Codable, Identifiable {
    
    // Automatically maps this property to the Firestore document ID.
    // The ID is optional because a new fruit may not have a document ID until it is saved.
    @DocumentID var id: String?
    
    // Name of the fruit stored in Firestore.
    var Name: String
    
    // Fruit family classification (example: Rosaceae).
    var Family: String
    
    // Biological order of the fruit (example: Rosales).
    var Order: String
    
    // Nutritional information stored as separate fields in Firestore.
    // Total calories contained in the fruit.
    var Calories: Double
    
    // Amount of carbohydrates in grams.
    var Carbs: Double
    
    // Amount of protein in grams.
    var Protein: Double
    
    // Amount of fat in grams.
    var Fat: Double
    
    // Amount of sugar in grams.
    var Sugar: Double
}


// Extension that provides conversion functionality between
// the Firestore database model (FruitModelDb)
// and the app display model (FruitModel).
extension FruitModelDb {
    
    // Converts a FruitModelDb object retrieved from Firebase
    // into a FruitModel object used by the app UI.
    func toFruitModel() -> FruitModel {
        
        FruitModel(
            // Converts the database fruit name into the app model name.
            name: Name,
            
            // Converts the database family field.
            family: Family,
            
            // Converts the database order field.
            order: Order,
            
            // Creates a Nutrition object using the stored Firestore values.
            nutritions: Nutrition(
                carbohydrates: Carbs,
                protein: Protein,
                fat: Fat,
                calories: Calories,
                sugar: Sugar
            )
        )
    }
}
