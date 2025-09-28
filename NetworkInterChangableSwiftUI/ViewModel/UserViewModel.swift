//
//  UserViewModel.swift
//  NetworkInterChangableSwiftUI
//
//  Created by Sabri Demir on 28.09.2025.
//

import Foundation
import Combine
class UserListViewModel: ObservableObject {
    
    
    @Published var userList = [UserViewModel]()
    
        
    private var service : Networkservice
    
    init(service : Networkservice) {
        self.service = service
    }
    
    
    
    func downloadUsers() async {
        
        var resource = ""
        
        if service.type == "Webservice" {
            resource = Constants.Urls.userExtension
        }else {
            resource = Constants.Paths.baseUrl
        }
        
        
        
        do{
            let users = try await service.download(resource)
            DispatchQueue.main.async {
                self.userList = users.map(UserViewModel.init)
            }
        }catch {
            print(error)
        }
    }
    
    
    
    
    
    
}










struct UserViewModel {
    
    let user : User
    
    var id : Int {
        user.id
    }
    
    var name : String {
        user.name
    }
    
    var email : String {
        user.email
    }
    
    var username : String {
        user.username
    }
    
    
    
}
