//
//  CelebrationOverlay.swift
//  Varai
//
//  Shown after practicing a letter. Displays accuracy and a cultural fact.
//

import SwiftUI

struct CelebrationOverlay: View {
    
    let letter: TamilLetter
    let accuracy: Double
    let userDrawingImage: UIImage?
    let onContinue: () -> Void
    let onTryAgain: () -> Void
    
    private var accuracyPercent: Int { Int(accuracy * 100) }
    
    @State private var animateIn = false
    @State private var showContent = false
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.6)
                .ignoresSafeArea()
            
            // Centered card
            VStack(spacing: 0) {
                
                // Large letter with glow
                ZStack {
                    Text(letter.character)
                        .font(.system(size: 100, weight: .medium))
                        .foregroundColor(Color("AccentSaffron"))
                        .scaleEffect(animateIn ? 1.0 : 0.6)
                }
                .animation(.spring(response: 0.8, dampingFraction: 0.6), value: animateIn)
                
                Spacer().frame(height: 20)
                
                // Accuracy ring + message
                VStack(spacing: 36) {
                    ZStack {
                        Circle()
                            .stroke(Color("CardBorder"), lineWidth: 4)
                            .frame(width: 72, height: 72)
                        
                        Circle()
                            .trim(from: 0, to: showContent ? accuracy : 0)
                            .stroke(
                                accuracyColor,
                                style: StrokeStyle(lineWidth: 4, lineCap: .round)
                            )
                            .frame(width: 72, height: 72)
                            .rotationEffect(.degrees(-90))
                            .animation(.easeOut(duration: 1.0), value: showContent)
                        
                        Text("\(accuracyPercent)%")
                            .font(.system(size: 22, weight: .semibold, design: .rounded))
                            .foregroundColor(Color("PrimaryText"))
                    }
                    
                    Text(message)
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(Color("PrimaryText"))
                        .multilineTextAlignment(.center)
                }
                .opacity(showContent ? 1 : 0)
                .offset(y: showContent ? 0 : 20)
                .animation(.easeOut(duration: 0.6).delay(0.3), value: showContent)
                
                Spacer().frame(height: 28)
                
                // Your drawing comparison
                if let img = userDrawingImage {
                    HStack(spacing: 36) {
                        VStack(spacing: 8) {
                            Text(letter.character)
                                .font(.system(size: 52, weight: .medium))
                                .foregroundColor(Color("AccentSaffron"))
                                .frame(width: 80, height: 64)
                            
                            Text("Reference")
                                .font(.system(size: 12, weight: .light))
                                .foregroundColor(Color("PrimaryText"))
                        }
                        
                        Rectangle()
                            .fill(Color("CardBorder"))
                            .frame(width: 0.5, height: 64)
                        
                        VStack(spacing: 8) {
                            Image(uiImage: img)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 80, height: 64)
                            
                            Text("Yours")
                                .font(.system(size: 12, weight: .light))
                                .foregroundColor(Color("PrimaryText"))
                        }
                    }
                    .padding(.horizontal, 35)
                    .padding(.vertical, 20)
                    .background(Color("AppBackground").opacity(0.5))
                    .cornerRadius(16)
                    .opacity(showContent ? 1 : 0)
                    .animation(.easeOut(duration: 0.5).delay(0.5), value: showContent)
                }
                
                Spacer().frame(height: 24)
                
                // Cultural fact
                Text(culturalFact)
                    .font(.system(size: 14, weight: .light))
                    .foregroundColor(Color("MutedText"))
                    .italic()
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .padding(.horizontal, 24)
                    .opacity(showContent ? 1 : 0)
                    .animation(.easeOut(duration: 0.5).delay(0.7), value: showContent)
                
                Spacer().frame(height: 32)
                
                // Action buttons
                HStack(spacing: 14) {
                    if accuracy < 0.8 {
                        Button {
                            onTryAgain()
                        } label: {
                            Text("Try Again")
                                .font(.system(size: 15, weight: .medium))
                                .foregroundColor(Color("PrimaryText"))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                                .background(Color("AppBackground").opacity(0.5))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color("CardBorder"), lineWidth: 0.5)
                                )
                                .cornerRadius(12)
                        }
                    }
                    
                    Button {
                        onContinue()
                    } label: {
                        Text("Continue")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color("AccentSaffron"))
                            .cornerRadius(12)
                    }
                }
                .opacity(showContent ? 1 : 0)
                .animation(.easeOut(duration: 0.5).delay(0.9), value: showContent)
            }
            .padding(36)
            .background(
                RoundedRectangle(cornerRadius: 28)
                    .fill(Color("CardSurface"))
                    .overlay(
                        RoundedRectangle(cornerRadius: 28)
                            .stroke(Color("CardBorder"), lineWidth: 0.5)
                    )
            )
            .padding(.horizontal, 48)
        }
        .onAppear {
            withAnimation {
                animateIn = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                showContent = true
            }
        }
    }
    
    private var accuracyColor: Color {
        if accuracy >= 0.8 {
            return Color("AccentSaffron")
        } else if accuracy >= 0.5 {
            return Color.orange
        } else {
            return Color.orange.opacity(0.6)
        }
    }
    
    private var message: String {
        if accuracy >= 0.8 {
            return "Beautiful! Your \(letter.character) looks great"
        } else if accuracy >= 0.5 {
            return "Nice effort! Keep practicing"
        } else {
            return "Good start with \(letter.character)!"
        }
    }
    
    private var culturalFact: String {
        letterFacts[letter.character] ?? "Tamil is one of the world's oldest living languages."
    }
}
