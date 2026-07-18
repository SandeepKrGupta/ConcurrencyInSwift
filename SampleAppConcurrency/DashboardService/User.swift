//
//  User.swift
//  SampleAppConcurrency
//
//  Created by Sandeep on 18/07/26.
//

struct User: Codable {
    let name: String
}

struct Order:Codable {
    let id: Int
    let user: User
}
