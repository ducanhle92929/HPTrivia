
//
//  SelectBooks.swift
//  HPTrivia
//
//  Created by Lê Đức Anh on 1/11/25.
//

import SwiftUI

struct SelectBooks: View {
    @Environment(\.dismiss) var dismiss
    
    @Environment(Game.self) private var game
//    @State private var showTempAlert = false
    
//    @State private var store = Store()
     private var store = Store()
    
    var activeBooks: Bool {
        
        for book in game.bookQuestion.books {
            
            if book.status == .active {
                return true
            }
        }
        return false
    }
    
    var body: some View {
        ZStack {
            Image("parchment")
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            
            VStack {
                Text("Bạn muốn xem câu hỏi từ cuốn sách nào?")
                    .font(.title)
                    .multilineTextAlignment(.center)
                    .padding()
                ScrollView {
                    LazyVGrid(columns:[GridItem(),GridItem()]) {
                        ForEach(game.bookQuestion.books) { book in
                            if book.status == .active ||
                                (book.status == .locked && store.purchased.contains(book.image)) {
                                ActiveBook(book: book)
                                    .task {
                                        game.bookQuestion.changeStatus(of: book.id, to: .active)
                                    }
                                    .onTapGesture {
                                        game.bookQuestion.changeStatus(of: book.id, to: .inactive)
                                    }
                                
                            } else if book.status == .inactive {
                               InactiveBook(book: book)
                                    .onTapGesture {
                                        game.bookQuestion.changeStatus(of: book.id, to: .active)
                                    }
                            } else {
                                LockedBook(book: book)
                                .onTapGesture {
//                                    showTempAlert.toggle()
//                                    game.bookQuestion.changeStatus(of: book.id, to: .active)
                                    let product = store.products[book.id - 4]
                                    
                                    Task {
                                        await store.purchase(product)
                                    }
                                }
                              
                            }
                        }
                    }
                    .padding()
                    
                    
                }
                if !activeBooks {
                    Text("Bạn phải chọn ít nhất một cuốn sách.")
                        .multilineTextAlignment(.center)
                }
                
                
                Spacer()
                Button("Done") {
                    game.bookQuestion.saveStatus()
                    dismiss()
                }
                .font(.largeTitle)
                .padding()
                .buttonStyle(.borderedProminent)
                .tint(.brown.mix(with: .black, by: 0.2))
                .foregroundStyle(.white)
                .disabled(!activeBooks)
                
            }
            .foregroundStyle(.black)
        }
//        .interactiveDismissDisabled(!activeBooks)
//        .alert("Bạn đã mua một gói câu hỏi mới!", isPresented: $showTempAlert) {
//            
//        }
        .interactiveDismissDisabled()
        .task {
            await store.loadProducts()
        }
    }
}

#Preview {
    SelectBooks()
        .environment(Game())
}









////
////  SelectBooks.swift
////  HPTrivia
////
////  Created by Lê Đức Anh on 1/11/25.
////
//
//import SwiftUI
//
//struct SelectBooks: View {
//    @Environment(\.dismiss) var dismiss
//    
//    @Environment(Game.self) private var game
//    @State private var showTempAlert = false
//    
//    
//    var activeBooks: Bool {
//        
//        for book in game.bookQuestion.books {
//            
//            if book.status == .active {
//                return true
//            }
//        }
//        return false
//    }
//    
//    var body: some View {
//        ZStack {
//            Image("parchment")
//                .resizable()
//                .ignoresSafeArea()
//                .background(.brown)
//            
//            VStack {
//                Text("Bạn muốn xem câu hỏi từ cuốn sách nào?")
//                    .font(.title)
//                    .multilineTextAlignment(.center)
//                    .padding()
//                ScrollView {
//                    LazyVGrid(columns:[GridItem(),GridItem()]) {
//                        ForEach(game.bookQuestion.books) { book in
//                            if book.status == .active {
//                                ZStack(alignment: .bottomTrailing) {
//                                    Image(book.image)
//                                        .resizable()
//                                        .scaledToFit()
//                                        .shadow(radius: 10)
//                                    
//                                    Image(systemName: "checkmark.seal.fill")
//                                        .font(.largeTitle)
////                                        .imageScale(.large)
////                                        .foregroundColor(.green)
//                                        .foregroundStyle(.green)
//                                        .shadow(radius: 1)
//                                        .padding(3)
//                                        
//                                }
//                                .onTapGesture {
//                                    game.bookQuestion.changeStatus(of: book.id, to: .inactive)
//                                }
//                            } else if book.status == .inactive {
//                                ZStack(alignment: .bottomTrailing) {
//                                    Image(book.image)
//                                        .resizable()
//                                        .scaledToFit()
//                                        .shadow(radius: 10)
//                                        .overlay {
//                                            Rectangle().opacity(0.33)
//                                        }
//                                    Image(systemName: "circle")
//                                        .font(.largeTitle)
////                                        .imageScale(.large)
//                                        
//                                        .foregroundStyle(.green.opacity(0.5))
//                                        .shadow(radius: 1)
//                                        .padding(3)
//                            
//                                }
//                                .onTapGesture {
//                                    game.bookQuestion.changeStatus(of: book.id, to: .active)
//                                }
//                            } else {
//                                ZStack {
//                                    Image(book.image)
//                                        .resizable()
//                                        .scaledToFit()
//                                        .shadow(radius: 10)
//                                        .overlay {
//                                            Rectangle().opacity(0.75)
//                                        }
//                                    
//                                    Image(systemName: "lock.fill")
//                                        .font(.largeTitle)
//                                        .imageScale(.large)
//                                        .shadow(color: .white, radius: 2)
//                                }
//                                .onTapGesture {
//                                    showTempAlert.toggle()
//                                    game.bookQuestion.changeStatus(of: book.id, to: .active)
//                                }
//                              
//                            }
//                        }
//                    }
//                    .padding()
//                    
//                    
//                }
//                if !activeBooks {
//                    Text("Bạn phải chọn ít nhất một cuốn sách.")
//                        .multilineTextAlignment(.center)
//                }
//                
//                
//                Spacer()
//                Button("Done") {
//                    dismiss()
//                }
//                .font(.largeTitle)
//                .padding()
//                .buttonStyle(.borderedProminent)
//                .tint(.brown.mix(with: .black, by: 0.2))
//                .foregroundStyle(.white)
//                .disabled(!activeBooks)
//                
//            }
//            .foregroundStyle(.black)
//        }
//        .interactiveDismissDisabled(!activeBooks)
//        .alert("Bạn đã mua một gói câu hỏi mới!", isPresented: $showTempAlert) {
//            
//        }
//    }
//}
//
//#Preview {
//    SelectBooks()
//        .environment(Game())
//}
