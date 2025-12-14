//
//  UserRepository.swift
//  UserListSwiftUI
//
//  Created by Samuel Rodrigo Baioco on 11/12/25.
//

// MARK: - Repository
protocol UserRepositoryProtocol {
    func fetchUsers() async -> [User]
}
