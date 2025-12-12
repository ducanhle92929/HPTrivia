//
//  Question.swift
//  HPTrivia
//
//  Created by Lê Đức Anh on 31/10/25.
//

struct Question: Codable {
    let id: Int
        let question: String
        let answer: String
        let wrong: [String] // Tên thuộc tính là 'wrong' giống hệt key trong JSON.
        let book: Int
        let hint: String
    
    
}
