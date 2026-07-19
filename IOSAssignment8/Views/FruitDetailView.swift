//
//  FruitDetailView.swift
//  IOSAssignment8
//
//  Created by Kyle Burk on 2026-07-17.
//

import SwiftUI


// View that displays detailed information about a selected fruit.
struct FruitDetailView: View {
    
    // The fruit object passed from the previous view.
    // Used to display the fruit's information.
    let fruit: FruitModel
    
    
    var body: some View {
        VStack(spacing: 15) {
            
            // Displays the fruit name as the main title.
            Text(fruit.name)
                .font(.largeTitle)
                .bold()
            
            
            // Displays basic fruit information.
            Text("Family: \(fruit.family)")
            Text("Order: \(fruit.order)")
            
            
            // Checks if nutrition information exists before displaying it.
            if let nutrition = fruit.nutritions {
                
                // Displays nutritional values for the fruit.
                Text("Calories: \(nutrition.calories)")
                Text("Carbs: \(nutrition.carbohydrates)g")
                Text("Protein: \(nutrition.protein)g")
                Text("Fat: \(nutrition.fat)g")
                Text("Sugar: \(nutrition.sugar)g")
                    .font(.subheadline)
                    .multilineTextAlignment(.center)
            }
            
            
            // Pushes content toward the top of the screen.
            Spacer()
        }
        
        // Adds spacing around the view content.
        .padding()
    }
}

#Preview {
    FruitDetailView(fruit: FruitModel(
    name: "Apple",
    family: "Rosaceae",
        order: "Pome",
    nutritions: Nutrition(carbohydrates: 22, protein: 5, fat: 3, calories: 96, sugar: 17.2)
    ))
}
