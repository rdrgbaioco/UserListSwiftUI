//
//  UserViewModel.swift
//  UserListSwiftUI
//
//  Created by Samuel Rodrigo Baioco on 11/12/25.
//

import Foundation
internal import Combine

@MainActor
class UserViewModel: ObservableObject {
    @Published var users: [User] = []
    @Published var isLoading: Bool = false
    
    private let repository: UserRepositoryProtocol
    
    init(repository: UserRepositoryProtocol? = nil) {
        if let repository {
            self.repository = repository
        } else {
            // Construct the default on the main actor inside the initializer
            self.repository = UserRepository()
        }
    }
    
    func loadUsers() async {
        isLoading = true
        users = await repository.fetchUsers()
        isLoading = false
    }
}
