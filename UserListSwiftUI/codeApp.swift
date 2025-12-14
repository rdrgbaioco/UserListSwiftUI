//
//  codeApp.swift
//  UserListSwiftUI
//
//  Created by Samuel Rodrigo Baioco on 11/12/25.
//

import SwiftUI

// MARK: - App Entry Point
@main
struct UsersApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                HomeView()
                    .tabItem {
                        Label("Home", systemImage: "house")
                    }

                UsersListView()
                    .tabItem {
                        Label("Users", systemImage: "person.3")
                    }
            }
        }
    }
}
