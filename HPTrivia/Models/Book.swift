//
//  Book.swift
//  HPTrivia
//
//  Created by Lê Đức Anh on 1/11/25.
//

struct Book: Codable, Identifiable {
    let id: Int
    let image: String
    let questions: [Question]
    var status: BookStatus
    
    
}
enum BookStatus: Codable {
    case active, inactive, locked
}
