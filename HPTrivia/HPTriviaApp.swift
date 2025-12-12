//
//  HPTriviaApp.swift
//  HPTrivia
//
//  Created by Lê Đức Anh on 31/10/25.
//

import SwiftUI

@main
struct HPTriviaApp: App {
    private var game = Game()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(game)
        }
    }
}

/**
 Màn hình giới thiệu (intro screen).

 Màn hình chơi game (gameplay screen).

 Logic xử lý game (game logic):

 Cách chọn câu hỏi ngẫu nhiên, không lặp lại.

 Cách tính điểm.

 Xử lý khi người dùng trả lời đúng (hiệu ứng "ăn mừng").

 Âm thanh (Audio): nhạc nền, hiệu ứng âm thanh.

 Hiệu ứng chuyển động (Animations).

 Mua hàng trong ứng dụng (In-App Purchases) và màn hình cửa hàng (store).

 Màn hình hướng dẫn cách chơi (instruction screen).

 Lọc câu hỏi theo sách (books).

 Lưu điểm số (persist scores).
 
 
 */
