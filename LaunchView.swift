//
//  LaunchView.swift
//  Varai
//
//  Created by SDC-USER on 26/02/26.
//

import SwiftUI

struct LaunchView: View {
    
    @Binding var hasStarted: Bool
    @State private var opacity = 0.0
    
    var body: some View {
        ZStack {
            
            Color("AppBackground")
                .ignoresSafeArea()
            
            VStack(spacing: 16) {
                
                Spacer()
                
                // Saffron glow behind title
                ZStack {
                    Circle()
                        .fill(Color("AccentSaffron").opacity(0.08))
                        .frame(width: 280, height: 280)
                        .blur(radius: 60)
                    
                    VStack(spacing: 12) {
                        Text("வரை")
                            .font(.system(size: 28, weight: .light))
                            .foregroundColor(Color("AccentSaffron").opacity(0.6))
                        
                        Text("Varai")
                            .font(.system(size: 84, weight: .thin))
                            .foregroundColor(Color("AccentSaffron"))
                        
                        Text("Discover the flow of Tamil script")
                            .font(.system(size: 25, weight: .light))
                            .foregroundColor(Color("MutedText"))
                    }
                }
                
                Spacer()
                
                Text("Tap anywhere to begin")
                    .font(.footnote)
                    .foregroundColor(Color("MutedText").opacity(0.6))
                    .padding(.bottom, 48)
            }
        }
        .opacity(opacity)
        .onAppear {
            withAnimation(.easeIn(duration: 1.2)) {
                opacity = 1.0
            }
        }
        .contentShape(Rectangle())
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.6)) {
                hasStarted = true
            }
        }
    }
}
