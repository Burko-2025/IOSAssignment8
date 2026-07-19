//
//  IOSAssignment8App.swift
//  IOSAssignment8
//
//  Created by Kyle Burk on 2026-07-17.
//

import SwiftUI
import FirebaseCore


// AppDelegate handles application-level setup tasks.
// Firebase is configured here when the app launches.
class AppDelegate: NSObject, UIApplicationDelegate {
    
    // Called when the app finishes launching.
    // This is where Firebase is initialized.
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil
    ) -> Bool {
        
        // Connects the app to Firebase using the project's configuration file.
        FirebaseApp.configure()

        return true
    }
}


// Main entry point for the SwiftUI application.
@main
struct YourApp: App {
    
    // Registers the AppDelegate with the SwiftUI app lifecycle.
    // This allows Firebase setup to run when the app starts.
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    
    var body: some Scene {
        
        // Defines the main window of the application.
        WindowGroup {
            
            // NavigationView provides navigation support
            // for moving between different screens in the app.
            NavigationView {
                ContentView()
            }
        }
    }
}
