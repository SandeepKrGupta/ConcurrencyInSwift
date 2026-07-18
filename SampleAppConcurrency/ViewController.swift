//
//  ViewController.swift
//  SampleAppConcurrency
//
//  Created by Sandeep on 18/07/26.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad()  {
        super.viewDidLoad()
        
        
        loadDashboardWithOutConcurrency()
//        Task{
//            do {
//                try await loadDashboardWithConcurrency()
//            }catch {
//                print(error.localizedDescription)
//            }
//        }
    }

    func loadDashboardWithOutConcurrency()  {
        
        let startDate = Date()
        
        let service = DashboardService()

        let profile = service.fetchProfile()
        print("Profile:\(profile)\n Time:\(Date().timeIntervalSince(startDate))\n\n")

        let notifications = service.fetchNotifications()
        print("notifications:\(notifications)\n Time:\(Date().timeIntervalSince(startDate))\n\n")

        let orders = service.fetchOrders()
        print("orders:\(orders)\n Time:\(Date().timeIntervalSince(startDate))\n\n")
        
        /*
         Output:
         Profile:User(name: "Sandeep")
          Time:2.0076029300689697


         notifications:[]
          Time:4.0088279247283936


         orders:[]
          Time:6.010042905807495

         
         */
    }
    func loadDashboardWithConcurrency() async throws {

        let startDate = Date()
        let service = DashboardServiceWithConcurrency()

        async let profile = service.fetchProfile()
        async let notifications = service.fetchNotifications()
        async let orders = service.fetchOrders()

        let dashboard = try await (
            profile,
            notifications,
            orders
        )

        print(dashboard)
        print("Total Time:\(Date().timeIntervalSince(startDate))\n\n")
    }
    /*
     Output:
     Total Time:3.0130279064178467
     
     Each task is allocated to different threads and processes concurrently, so the total time is around 3 seconds.
     */

}

