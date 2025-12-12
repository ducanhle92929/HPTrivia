//
//  Instructions.swift
//  HPTrivia
//
//  Created by Lê Đức Anh on 31/10/25.
//

import SwiftUI

struct Instructions: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
                    Image("parchment")
                        .resizable()
                        .ignoresSafeArea()
                        .background(.brown)

                    VStack {
                        Image(.appiconwithradius)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 150)
                            .padding(.top)

                        ScrollView {
                            Text("How To Play")
                                .font(.largeTitle)
                                .padding()
                            VStack(alignment: .leading, spacing: 20) {
                                

                                Text("Chào mừng bạn đến với HP Trivia! Trong trò chơi này, bạn sẽ được hỏi những câu hỏi ngẫu nhiên từ sách HP và phải đoán đúng câu trả lời, nếu không bạn sẽ bị trừ điểm!😱")
                                
                                Text("Mỗi câu hỏi được 5 điểm, nhưng nếu bạn trả lời sai, bạn sẽ mất 1 điểm.")
                                
                                Text("Nếu bạn đang gặp khó khăn với một câu hỏi, có một tùy chọn để hiển thị gợi ý hoặc hiển thị cuốn sách trả lời câu hỏi. Nhưng hãy cẩn thận! Sử dụng những tùy chọn này cũng sẽ bị trừ 1 điểm mỗi lần.")
                                
                                Text("Khi bạn chọn câu trả lời đúng, bạn sẽ được thưởng tất cả số điểm còn lại của câu hỏi đó và số điểm này sẽ được cộng vào tổng điểm của bạn.")

                                
                            }
                            .foregroundStyle(.black)
                            .font(.title3)
                            .padding(.horizontal)
                            
                            Text("Good Luck!")
                                .font(.title)
                        }
                        .foregroundStyle(.black)

                        Spacer()
                        Button("Done") {
                            dismiss()
                        }
                        .font(.largeTitle)
                        .padding()
                        .buttonStyle(.borderedProminent)
                        .tint(.brown.mix(with: .black, by: 0.2))
                        .foregroundStyle(.white)
                       
                        
                    }
                }
    }
}

#Preview {
    Instructions()
}
