//
//  LocaleService.swift
//  NetworkInterChangableSwiftUI
//
//  Created by Sabri Demir on 28.09.2025.
//

import Foundation

class LocaleService : Networkservice {
    
    var type: String = "LocalService"
    
    func download(_ resource : String) async throws -> [User] {
        
        guard let path = Bundle.main.path(forResource: resource, ofType: "json") else {
            fatalError("Resource not found")
        }
        
        let data = try Data(contentsOf: URL(fileURLWithPath: path))
        
        return try JSONDecoder().decode([User].self, from: data)
        
    }
    
    
    
}
