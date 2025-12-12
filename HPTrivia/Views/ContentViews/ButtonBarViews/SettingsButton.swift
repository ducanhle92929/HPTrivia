//
//  SettingsButton.swift
//  HPTrivia
//
//  Created by Lê Đức Anh on 1/11/25.
//

import SwiftUI

struct SettingsButton: View {
    @State private var showInstructions = false
    @Binding var animateViewsIn: Bool
    let geo: GeometryProxy
    @State private var showSettings: Bool = false
    var body: some View {
        VStack {
            if animateViewsIn {
                Button {
                    showSettings.toggle()
                }label: {
                    Image(systemName: "gearshape.fill")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .shadow(radius: 5)
                }
                .transition(.offset(x: geo.size.width / 4))
            }
        }
        .animation(.easeOut(duration: 0.7).delay(2.7), value: animateViewsIn)
        .sheet(isPresented:$showSettings) {
            SelectBooks()
        }
    }
}

#Preview {
    GeometryReader { geo in
        SettingsButton(animateViewsIn: .constant(true), geo: geo)
            .environment(Game())
    }
    
}
