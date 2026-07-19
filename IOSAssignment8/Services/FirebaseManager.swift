//
//  FirebaseManager.swift
//  IOSAssignment8
//
//  Created by Kyle Burk on 2026-07-17.
//

import FirebaseCore

class FirebaseManager {
    static let shared = FirebaseManager()
    
    private init() {
        FirebaseApp.configure()
    }
}
