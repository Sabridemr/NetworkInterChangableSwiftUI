//
//  ContentView.swift
//  NetworkInterChangableSwiftUI
//
//  Created by Sabri Demir on 28.09.2025.
//

import SwiftUI

struct ContentView: View {
    
    @ObservedObject var userListViewModel : UserListViewModel
    
    init(){
        self.userListViewModel = UserListViewModel(service: LocaleService())
    }
    
    var body: some View {
        
            List(userListViewModel.userList , id:\.id){user in
                VStack {
                    
                    Text(user.username)
                        .font(.title3)
                        .foregroundColor(.blue)
                        .frame(maxWidth: .infinity , alignment: .leading)
                    Text(user.name)
                        .foregroundColor(.green)
                        .frame(maxWidth: .infinity , alignment: .leading)
                    Text(user.email)
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity , alignment: .leading)
                    
                    
                }
                
                
            }.task {
                await userListViewModel.downloadUsers()
            }
    }
}

#Preview {
    ContentView()
}
