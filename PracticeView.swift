//
//  PracticeView.swift
//  Varai
//
//  Created by Abhinaya Rajarajan on 26/02/26.
//

import SwiftUI
import AVFoundation
import PencilKit

struct PracticeView: View {
    
    let letters: [TamilLetter]
    @State var currentIndex: Int
    
    @State private var synthesizer = AVSpeechSynthesizer()
    
    var letter: TamilLetter {
        letters[currentIndex]
    }
    
    @State private var clearCanvasTrigger = false
    @State private var showGuide = true
    
    // Stroke replay
    enum PracticeMode {
        case watching
        case practicing
    }
    @State private var practiceMode: PracticeMode = .practicing
    @StateObject private var animator = StrokeAnimator()
    @State private var canvasSize: CGSize = .zero
    
    // For saving strokes (temporary — remove after recording all letters)
    @State private var canvasViewRef: PKCanvasView?
    @State private var showSavedConfirmation = false
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()
            
            VStack(spacing: 40) {
                
                // Letter Header
                VStack(spacing: 8) {
                    Text(letter.character)
                        .font(.system(size: 120, weight: .medium))
                        .foregroundColor(Color("AccentSaffron"))
                    
                    HStack(spacing: 10) {
                        Text(letter.transliteration)
                            .font(.system(size: 20, weight: .light))
                            .foregroundColor(Color("MutedText"))
                        
                        Button {
                            speak(letter.pronunciation)
                        } label: {
                            Image(systemName: "speaker.wave.2.fill")
                                .font(.system(size: 16))
                                .foregroundColor(Color("AccentSaffron"))
                                .padding(8)
                                .background(Color("AccentSaffron").opacity(0.12))
                                .clipShape(Circle())
                        }
                    }
                }
                .padding(.top, 60)
                
                // Guide toggle (only when practicing)
                if practiceMode == .practicing {
                    Button(showGuide ? "Hide Guide" : "Show Guide") {
                        showGuide.toggle()
                    }
                    .foregroundColor(Color("MutedText"))
                }
                
                // Canvas
                ZStack {
                    // Faint guide: always on when watching, toggleable when practicing
                    if practiceMode == .watching || showGuide {
                        GeometryReader { geo in
                            Text(letter.character)
                                .font(.system(size: geo.size.height * 0.7))
                                .foregroundColor(Color("AccentSaffron").opacity(0.08))
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .offset(y: -geo.size.height * 0.09)
                        }
                    }
                    
                    if practiceMode == .watching {
                        ReplayCanvasView(drawing: animator.currentDrawing)
                    } else {
                        CanvasView(
                            clearTrigger: $clearCanvasTrigger,
                            onCanvasReady: { canvas in
                                DispatchQueue.main.async {
                                    canvasViewRef = canvas
                                }
                            }
                        )
                    }
                }
                .frame(height: 500)
                .background(
                    GeometryReader { geo in
                        Color("CardSurface")
                            .onAppear {
                                canvasSize = geo.size
                                startWatchingIfAvailable()
                            }
                    }
                )
                .cornerRadius(24)
                .padding(.horizontal, 40)
                
                // Buttons
                if practiceMode == .watching {
                    watchingButtons
                } else {
                    practicingButtons
                }
                
                Spacer()
            }
            
            // Save confirmation overlay
            if showSavedConfirmation {
                VStack {
                    Spacer()
                    Text("Stroke Saved ✓")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.white)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color("AccentSaffron").cornerRadius(20))
                        .padding(.bottom, 40)
                }
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .navigationTitle(letter.character)
        .onChange(of: currentIndex) { _ in
            startWatchingIfAvailable()
        }
    }
    
    // MARK: - Watching Mode Buttons
    
    private var watchingButtons: some View {
        HStack(spacing: 24) {
            Button {
                startWatchingIfAvailable()
            } label: {
                Label("Watch Again", systemImage: "arrow.counterclockwise")
            }
            .foregroundColor(Color("MutedText"))
            
            Button {
                practiceMode = .practicing
                clearCanvasTrigger = true
                animator.stop()
            } label: {
                Label("Try it Yourself", systemImage: "pencil.tip")
            }
            .foregroundColor(Color("AccentSaffron"))
        }
        .opacity(animator.animationComplete ? 1.0 : 0.4)
        .disabled(!animator.animationComplete)
        .animation(.easeInOut(duration: 0.3), value: animator.animationComplete)
    }
    
    // MARK: - Practicing Mode Buttons
    
    private var practicingButtons: some View {
        HStack(spacing: 24) {
            
            Button("Clear") {
                clearCanvasTrigger = true
            }
            .foregroundColor(Color("MutedText"))
            
            // TEMPORARY: Save button — remove after recording all letters
            Button {
                saveCurrentStroke()
            } label: {
                Label("Save", systemImage: "square.and.arrow.down")
            }
            .foregroundColor(Color("AccentSaffron").opacity(0.7))
            
            if StrokeDataManager.hasRecording(for: letter.character) {
                Button {
                    startWatchingIfAvailable()
                } label: {
                    Label("Watch", systemImage: "play.fill")
                }
                .foregroundColor(Color("AccentSaffron"))
            }
            
            NavigationLink("See in Words") {
                WordsView(letter: letter)
            }
            .foregroundColor(Color("AccentSaffron"))
            
            Button(currentIndex == letters.count - 1 ? "Done" : "Next") {
                goToNextLetter()
            }
            .foregroundColor(Color("PrimaryText"))
        }
    }
    
    // MARK: - Actions
    
    private func startWatchingIfAvailable() {
        guard canvasSize != .zero else { return }
        
        if let drawing = StrokeDataManager.load(for: letter.character, targetSize: canvasSize) {
            practiceMode = .watching
            animator.startReplay(drawing: drawing)
        } else {
            practiceMode = .practicing
        }
    }
    
    // TEMPORARY: Remove after recording all letters
    private func saveCurrentStroke() {
        print("Save tapped — canvasViewRef: \(canvasViewRef != nil), canvasSize: \(canvasSize)")
        guard let canvas = canvasViewRef, canvasSize != .zero else {
            print("Save failed: canvasViewRef is nil or canvasSize is zero")
            return
        }
        let drawing = canvas.drawing
        print("Drawing has \(drawing.strokes.count) strokes")
        
        guard !drawing.strokes.isEmpty else {
            print("Save failed: no strokes drawn")
            return
        }
        
        StrokeDataManager.save(drawing: drawing, canvasSize: canvasSize, for: letter.character)
        print("Saved stroke for \(letter.character)")
        
        withAnimation(.easeInOut(duration: 0.3)) {
            showSavedConfirmation = true
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation(.easeInOut(duration: 0.3)) {
                showSavedConfirmation = false
            }
        }
    }
    
    func goToNextLetter() {
        if currentIndex < letters.count - 1 {
            currentIndex += 1
            clearCanvasTrigger = true
        } else {
            dismiss()
        }
    }
    
    func speak(_ text: String) {
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "ta-IN") ?? AVSpeechSynthesisVoice(language: "en-IN")
        utterance.rate = 0.4
        let synthesizer = AVSpeechSynthesizer()
        synthesizer.speak(utterance)
    }
}
