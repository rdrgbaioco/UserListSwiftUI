//
//  UserRepository.swift
//  UserListSwiftUI
//
//  Created by Samuel Rodrigo Baioco on 11/12/25.
//

import Foundation

class UserRepository: UserRepositoryProtocol {
    func fetchUsers() async -> [User] {
        // Simulate network delay
        try? await Task.sleep(nanoseconds: 500_000_000)
        
        // Generate 40 mock users
        let users: [User] = (1...40).map { index in
            let id = UUID()
            let name = "User \(index)"
            let email = "user\(index)@example.com"
            // Alternate active status for variety
            let active = index % 2 == 0
            return User(id: id, name: name, email: email, active: active)
        }

        return users
    }
}
