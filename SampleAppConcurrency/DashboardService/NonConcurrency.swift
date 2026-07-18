//
//  NonConcurrency.swift
//  SampleAppConcurrency
//
//  Created by Sandeep on 18/07/26.
//

import Foundation


struct DashboardService {

    func fetchProfile()  -> User {
        Thread.sleep(forTimeInterval: 2)
        return User(name: "Sandeep")
    }

    func fetchNotifications()  -> [Notification] {
        Thread.sleep(forTimeInterval: 2)
        return []
    }

    func fetchOrders() -> [Order] {
        Thread.sleep(forTimeInterval: 2)
        return []
    }
}
