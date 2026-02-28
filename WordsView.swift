//
//  WordsView.swift
//  Varai
//
//  Created by Abhinaya Rajarajan on 26/02/26.
//

import SwiftUI
import AVFoundation

struct WordsView: View {
    
    let letter: TamilLetter
    
    @State private var synthesizer = AVSpeechSynthesizer()
    
    var body: some View {
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 40) {
                    
                    // Letter pronunciation header
                    VStack(spacing: 6) {
                        Text("See this letter in words")
                            .font(.system(size: 22, weight: .medium))
                            .foregroundColor(Color("PrimaryText"))
                        
                        HStack(spacing: 8) {
                            Text(letter.transliteration)
                                .font(.system(size: 16, weight: .light))
                                .foregroundColor(Color("MutedText"))
                            
                            Button {
                                speakLetter(letter)
                            } label: {
                                Image(systemName: "speaker.wave.2.fill")
                                    .font(.system(size: 14))
                                    .foregroundColor(Color("AccentSaffron"))
                                    .padding(7)
                                    .background(Color("AccentSaffron").opacity(0.12))
                                    .clipShape(Circle())
                            }
                        }
                    }
                    .padding(.top, 60)
                    
                    ForEach(letter.exampleWords) { word in
                        
                        VStack(alignment: .leading, spacing: 12) {
                            
                            HStack {
                                HighlightedWordView(
                                    word: word.tamil,
                                    highlight: letter.character
                                )
                                
                                Spacer()
                                
                                Button {
                                    speak(word.tamil)
                                } label: {
                                    Image(systemName: "speaker.wave.2.fill")
                                        .font(.system(size: 14))
                                        .foregroundColor(Color("AccentSaffron"))
                                        .padding(8)
                                        .background(Color("AccentSaffron").opacity(0.12))
                                        .clipShape(Circle())
                                }
                            }
                            
                            Text(word.english)
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(Color("PrimaryText"))
                            
                            Text(word.culturalNote)
                                .font(.system(size: 14, weight: .light))
                                .foregroundColor(Color("MutedText"))
                                .italic()
                        }
                        .padding()
                        .background(Color("CardSurface"))
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color("CardBorder"), lineWidth: 0.5)
                        )
                        .cornerRadius(16)
                    }
                    
                    Spacer()
                }
                .padding(.horizontal, 40)
            }
        }
        .navigationTitle("Words")
    }
    
    func speakLetter(_ letter: TamilLetter) {
        let hasTamilVoice = AVSpeechSynthesisVoice.speechVoices().contains { $0.language.hasPrefix("ta") }
        
        let utterance: AVSpeechUtterance
        if hasTamilVoice {
            utterance = AVSpeechUtterance(string: letter.character)
            utterance.voice = AVSpeechSynthesisVoice(language: "ta-IN")
        } else {
            utterance = AVSpeechUtterance(string: letter.pronunciation)
            utterance.voice = AVSpeechSynthesisVoice(language: "en-IN")
        }
        utterance.rate = 0.4
        synthesizer.speak(utterance)
    }
    
    func speak(_ text: String) {
        let hasTamilVoice = AVSpeechSynthesisVoice.speechVoices().contains { $0.language.hasPrefix("ta") }
        let utterance = AVSpeechUtterance(string: text)
        if hasTamilVoice {
            utterance.voice = AVSpeechSynthesisVoice(language: "ta-IN")
        } else {
            utterance.voice = AVSpeechSynthesisVoice(language: "en-IN")
        }
        utterance.rate = 0.4
        synthesizer.speak(utterance)
    }
}


struct HighlightedWordView: View {
    
    let word: String
    let highlight: String
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(Array(word), id: \.self) { char in
                Text(String(char))
                    .font(.system(size: 40, weight: .medium))
                    .foregroundColor(
                        String(char) == highlight
                        ? Color("AccentSaffron")
                        : Color("PrimaryText")
                    )
            }
        }
    }
}
