//
//  UserListView.swift
//  UserListSwiftUI
//
//  Created by Samuel Rodrigo Baioco on 11/12/25.
//

import SwiftUI


struct UsersListView: View {
    @StateObject private var viewModel = UserViewModel()
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading users...")
                } else {
                    List {
                        ForEach(viewModel.users) { user in
                            NavigationLink(destination: UserDetailView(user: user)) {
                                UserRowView(user: user)
                            }
                        }
                        .onDelete(perform: deleteItem)
                        .onMove(perform: moveItem)
                        .swipeActions(edge: .leading) {
                            HStack {
                                Button(action: { print("Edit") }) {
                                    Text("Edit action")
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Users")
            .task {
                if (viewModel.users.isEmpty) {
                    await viewModel.loadUsers()
                }
            }
        }
    }
    
    private func moveItem(offsets: IndexSet, item: Int) {
        withAnimation {
            for index in offsets {
                print("Move item at: \(index) to \(item)")
            }
        }
    }
    
    private func deleteItem(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                print("Delete item at: \(index)")
            }
        }
    }
}

struct UserRowView: View {
    let user: User
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(user.name)
                    .font(.headline)
                Text(user.email)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Circle()
                .fill(user.active ? Color.green : Color.gray)
                .frame(width: 10, height: 10)
        }
        .padding(.vertical, 4)
    }
}
