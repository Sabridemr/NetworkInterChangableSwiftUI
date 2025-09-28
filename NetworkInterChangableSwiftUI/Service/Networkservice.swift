//
//  Networkservice.swift
//  NetworkInterChangableSwiftUI
//
//  Created by Sabri Demir on 28.09.2025.
//

import Foundation


protocol Networkservice {
    func download(_ resource : String) async throws -> [User]
    
    var type : String { get }
    
}
