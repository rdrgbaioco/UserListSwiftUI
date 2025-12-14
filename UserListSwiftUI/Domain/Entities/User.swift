//
//  User.swift
//  UserListSwiftUI
//
//  Created by Samuel Rodrigo Baioco on 11/12/25.
//

import Foundation

// MARK: - Entity
struct User: Identifiable {
    let id: UUID
    let name: String
    let email: String
    let active: Bool
}
