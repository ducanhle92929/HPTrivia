//
//  BookQuestions.swift
//  HPTrivia
//
//  Created by Lê Đức Anh on 1/11/25.
//

import Foundation

@Observable
class BookQuestions {
    var books: [Book] = []
    
    let savePath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appending(path: "BookStatuses")
    
    
    init() {
        loadStatus()
    }
    
    private func decodeQuestions() -> [Question] {
        var decodeQuestions: [Question] = []
        if let url = Bundle.main.url(forResource: "trivia", withExtension: "json") {
            do {
                let data = try Data(contentsOf: url)
                decodeQuestions = try JSONDecoder().decode([Question].self, from: data)
            }catch {
                print("Eror JSON Data: \(error)")
            }
        }
        return decodeQuestions
    }
    
    
    private func organizeQuestions(_ questions: [Question]) -> [[Question]] {
            var organizedQuestions: [[Question]] = [[], [], [], [], [], [], [], []] // 8 mảng rỗng

            for question in questions {
                organizedQuestions[question.book].append(question)
            }

            return organizedQuestions
        }
    
    private func populateBooks(with questions: [[Question]]) {
            books.append(Book(id: 1, image: "hp1", questions: questions[1], status: .active))
            books.append(Book(id: 2, image: "hp2", questions: questions[2], status: .active))
            books.append(Book(id: 3, image: "hp3", questions: questions[3], status: .inactive))
            books.append(Book(id: 4, image: "hp4", questions: questions[4], status: .locked))
            books.append(Book(id: 5, image: "hp5", questions: questions[5], status: .locked))
            books.append(Book(id: 6, image: "hp6", questions: questions[6], status: .locked))
            books.append(Book(id: 7, image: "hp7", questions: questions[7], status: .locked))
        }
    func changeStatus(of id: Int, to status: BookStatus) {
        books[id - 1].status = status
//            if let index = books.firstIndex(where: { $0.id == id }) {
//                 books[index].status = status
//            }
       
        }
    func saveStatus() {
            do {
                let data = try JSONEncoder().encode(books)
                try data.write(to: savePath)
                
            } catch {
                print("Không thể lưu dữ liệu: \(error)")
            }
        }
    
    func loadStatus() {
            do {
                let data = try Data(contentsOf: savePath)
                books = try JSONDecoder().decode([Book].self, from: data)
                
            } catch {
                // Đọc file JSON và lấy ra MỘT mảng lớn [Question]
                let decodedQuestions = decodeQuestions()
                
                // Phân loại mảng lớn đó thành MẢNG CỦA CÁC MẢNG [[Question]]
                let organizedQuestions = organizeQuestions(decodedQuestions)
                
                //Dùng mảng đã phân loại để tạo 7 đối tượng Book
                populateBooks(with: organizedQuestions)
                print("Không thể tải điểm (có thể là lần đầu mở app): \(error)")
            }
        }
}
