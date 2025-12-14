//
//  HomeView.swift
//  UserListSwiftUI
//
//  Created by Samuel Rodrigo Baioco on 11/12/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Image(systemName: "house.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)

                Text("Welcome Home")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("This is the home page of the app.")
                    .font(.body)
                    .foregroundColor(.secondary)
            }
            .padding()
            .navigationTitle("Home")
        }
    }
}

#Preview {
    HomeView()
}
