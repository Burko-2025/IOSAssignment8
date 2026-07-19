//
//  FruitModel.swift
//  IOSAssignment8
//
//  Created by Kyle Burk on 2026-07-17.
//

import Foundation

// A model that represents a fruit returned from the API.
// Identifiable allows SwiftUI views like List and ForEach to uniquely identify each fruit.
// Hashable allows the model to be used in collections and comparisons.
// Decodable allows the model to be created from JSON data.
struct FruitModel: Identifiable, Hashable, Decodable {
    
    // Unique identifier automatically generated for each fruit.
    // This is used by SwiftUI to track individual items.
    let id = UUID()
    
    // The name of the fruit (example: "Apple", "Banana")
    let name: String
    
    // The fruit family it belongs to (example: "Rosaceae")
    let family: String
    
    // The biological order of the fruit (example: "Rosales")
    let order: String
    
    // Optional nutrition information for the fruit.
    // Some API responses may not include nutrition data, so it can be nil.
    let nutritions: Nutrition?
}


// A model that stores nutritional information about a fruit.
// Hashable allows this object to be compared and stored in collections.
// Decodable allows it to be decoded from JSON returned by the API.
struct Nutrition: Hashable, Decodable {
    
    // Amount of carbohydrates in grams.
    let carbohydrates: Double
    
    // Amount of protein in grams.
    let protein: Double
    
    // Amount of fat in grams.
    let fat: Double
    
    // Total calories contained in the fruit.
    let calories: Double
    
    // Amount of sugar in grams.
    let sugar: Double
}
