//
//  ActiveBook.swift
//  HPTrivia
//
//  Created by Lê Đức Anh on 1/11/25.
//

import SwiftUI

struct ActiveBook: View {
    @State var book: Book
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            Image(book.image)
                .resizable()
                .scaledToFit()
                .shadow(radius: 10)
            
            Image(systemName: "checkmark.seal.fill")
                .font(.largeTitle)
//                                        .imageScale(.large)
//                                        .foregroundColor(.green)
                .foregroundStyle(.green)
                .shadow(radius: 1)
                .padding(3)
                
        }
    }
}

#Preview {
    ActiveBook(book: BookQuestions().books[0])
}
