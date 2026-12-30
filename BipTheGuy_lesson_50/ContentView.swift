//
//  ContentView.swift
//  BipTheGuy_lesson_50
//
//  Created by Mohammed on 30/12/2026.
//

import SwiftUI
import AVFAudio

struct ContentView: View {
    @State private var audioPlayer: AVAudioPlayer!
    @State private var isFullSize : Bool = true
    var body: some View {
        VStack {
            Spacer()
           Image("clown")
                .resizable()
                .scaledToFit()
                .scaleEffect(isFullSize ? 1.0 : 0.9)
                .onTapGesture {
                    playSound(path: "punchSound")
                    isFullSize = false
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.3)) {
                        isFullSize = true
                    }
                }
            Spacer()
            Button {
//                TODO action will do
            } label: {
                Label("Photo Library", systemImage:"photo.on.rectangle" )
            }

                
        }
        .padding()
    }
    func playSound(path soundName: String ){
        if audioPlayer != nil && audioPlayer.isPlaying {
            audioPlayer.stop()
        }
        guard let soundFile = NSDataAsset(name: soundName) else {
            print("Could Not Read File")
            return
        }
        do{
            audioPlayer =  try AVAudioPlayer(data: soundFile.data)
            audioPlayer.play()
        } catch {
            print("Error: \(error.localizedDescription) Creating sound")
        }
    }
}

#Preview {
    ContentView()
}
