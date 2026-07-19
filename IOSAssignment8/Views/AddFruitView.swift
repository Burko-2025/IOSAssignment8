//
//  AddFruitView.swift
//  IOSAssignment8
//
//  Created by Kyle Burk on 2026-07-19.
//


import SwiftUI


// View used to add a new fruit and save it to Firebase.
struct AddFruitView: View {

    // Closure that runs after a fruit is successfully saved.
    // Used to refresh the fruit list in the parent view.
    let onSave: () async -> Void

    // Allows the view to dismiss itself (close the sheet/navigation view).
    @Environment(\.dismiss) private var dismiss


    // User input fields for fruit information.
    @State private var name = ""
    @State private var family = ""
    @State private var order = ""


    // User input fields for nutrition information.
    // Stored as Strings because TextFields work with text input.
    @State private var calories = ""
    @State private var carbs = ""
    @State private var protein = ""
    @State private var fat = ""
    @State private var sugar = ""


    var body: some View {
        NavigationStack {
            Form {

                // Section containing basic fruit details.
                Section("Fruit Information") {

                    TextField("Name", text: $name)
                    TextField("Family", text: $family)
                    TextField("Order", text: $order)
                }


                // Section containing nutritional values.
                Section("Nutrition") {

                    // Decimal keyboard is used because nutrition values are numbers.
                    TextField("Calories", text: $calories)
                        .keyboardType(.decimalPad)

                    TextField("Carbs", text: $carbs)
                        .keyboardType(.decimalPad)

                    TextField("Protein", text: $protein)
                        .keyboardType(.decimalPad)

                    TextField("Fat", text: $fat)
                        .keyboardType(.decimalPad)

                    TextField("Sugar", text: $sugar)
                        .keyboardType(.decimalPad)
                }
            }

            // Title shown at the top of the navigation bar.
            .navigationTitle("Add Fruit")

            .toolbar {

                // Cancel button closes the Add Fruit screen.
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }


                // Save button creates and uploads the new fruit.
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {
                        Task {
                            await saveFruit()
                        }
                    }
                }
            }
        }
    }


    // Creates a FruitModelDb object from the user input
    // and saves it to Firebase Firestore.
    func saveFruit() async {

        // Convert the text fields into a database fruit model.
        // Double() converts nutrition strings into numbers.
        // If conversion fails, it defaults to 0.
        let fruit = FruitModelDb(
            Name: name,
            Family: family,
            Order: order,
            Calories: Double(calories) ?? 0,
            Carbs: Double(carbs) ?? 0,
            Protein: Double(protein) ?? 0,
            Fat: Double(fat) ?? 0,
            Sugar: Double(sugar) ?? 0
        )


        do {
            // Sends the new fruit to Firebase Firestore.
            try await FruitService.shared.addFruit(fruit)


            // Refreshes the fruit list after saving.
            await onSave()


            // Closes the Add Fruit view.
            dismiss()

        } catch {
            // Prints any Firebase errors for debugging.
            print(error.localizedDescription)
        }
    }
}
