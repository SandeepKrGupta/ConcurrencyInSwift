//
//  Concurrency.swift
//  SampleAppConcurrency
//
//  Created by Sandeep on 18/07/26.
//

import Foundation


struct DashboardServiceWithConcurrency {
    
    func fetchProfile() async throws -> User {
        try await Task.sleep(for: .seconds(2))
        return User(name: "Sandeep")
        
    }
    
    func fetchNotifications() async throws -> [Notification] {
        try await Task.sleep(for: .seconds(3))
        return []
        
    }
    
    func fetchOrders() async throws -> [Order] {
        try await Task.sleep(for: .seconds(2))
        return []
        
    }
}
