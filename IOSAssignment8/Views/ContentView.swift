//
//  ContentView.swift
//  IOSAssignment8
//
//  Created by Kyle Burk on 2026-07-17.
//

import SwiftUI


// Main view that displays the list of fruits.
// Allows users to search, view details, and add new fruits.
struct ContentView: View {
    
    // Stores the list of fruits displayed in the app.
    @State private var fruits: [FruitModel] = []
    
    // Stores the user's search input.
    @State private var searchText = ""
    
    // Controls the loading screen while data is being fetched.
    @State private var isLoading = true
    
    // Stores any error message that occurs while loading data.
    @State private var errorMessage: String?
    
    // Controls whether the Add Fruit sheet is displayed.
    @State private var showingAddFruit = false
    
    
    // Filters the fruit list based on the search text.
    // If no search text exists, all fruits are displayed.
    var filteredFruits: [FruitModel] {
        if searchText.isEmpty {
            return fruits
        } else {
            return fruits.filter {
                $0.name.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    
    var body: some View {
        NavigationStack {
            
            // Displays different views depending on the app state.
            Group {
                
                // Shows a loading indicator while fetching fruit data.
                if isLoading {
                    ProgressView("Loading Fruits...")
                    
                    
                // Displays an error message if loading fails.
                } else if let errorMessage = errorMessage {
                    Text("Error: \(errorMessage)")
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                        .padding()
                    
                    
                // Displays the list of fruits once data has loaded.
                } else {
                    List(filteredFruits) { fruit in
                        
                        // Allows navigation to a detailed fruit view.
                        NavigationLink(value: fruit) {
                            Text(fruit.name)
                                .font(.headline)
                        }
                    }
                    
                    // Defines the destination when a fruit is selected.
                    .navigationDestination(for: FruitModel.self) { fruit in
                        FruitDetailView(fruit: fruit)
                    }
                    
                    // Adds a search bar to filter fruits.
                    .searchable(
                        text: $searchText,
                        placement: .navigationBarDrawer(displayMode: .always),
                        prompt: "Search fruits"
                    )
                }
            }
            
            
            // Adds buttons to the navigation toolbar.
            .toolbar {
                
                // Button at the bottom of the screen to add a new fruit.
                ToolbarItem(placement: .bottomBar) {
                    Button {
                        showingAddFruit = true
                    } label: {
                        HStack {
                            Image(systemName: "plus.circle.fill")
                            Text("Add Fruit")
                        }
                    }
                }
            }
            
            
            // Opens the Add Fruit screen as a sheet.
            .sheet(isPresented: $showingAddFruit) {
                AddFruitView {
                    
                    // Reloads the fruit list after a new fruit is added.
                    await loadFruits()
                }
            }
            
            
            // Title displayed in the navigation bar.
            .navigationTitle("Fruits")
            
            
            // Loads fruit data when the view first appears.
            .task {
                await loadFruits()
            }
        }
    }
    
    
    // Fetches fruit data from both the API and Firebase Firestore.
    // Combines both sources into one list displayed in the app.
    func loadFruits() async {
        do {
            // Fetch fruits from the external API.
            let apiFruits = try await FruitService.shared.fetchFruits()
            
            // Fetch user-added fruits from Firebase.
            let firebaseFruits = try await FruitService.shared.fetchFruitDb()
            
            
            // Combine API fruits and Firebase fruits into one array.
            // Firebase objects are converted into FruitModel objects first.
            fruits = apiFruits + firebaseFruits.map { $0.toFruitModel() }
            
            
            // Hide loading indicator after data loads successfully.
            isLoading = false
            
        } catch {
            // Display error message if fetching fails.
            errorMessage = error.localizedDescription
            isLoading = false
        }
    }
}

#Preview {
    ContentView()
}
