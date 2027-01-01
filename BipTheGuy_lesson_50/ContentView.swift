//
//  ContentView.swift
//  BipTheGuy_lesson_50
//
//  Created by Mohammed on 30/12/2026.
//

import SwiftUI
import AVFAudio
import PhotosUI

struct ContentView: View {
    @State private var audioPlayer: AVAudioPlayer!
    @State private var isFullSize : Bool = true
    @State private var selectedPhoto : PhotosPickerItem?
    @State private var bipImage   =   Image("clown")
    /// The content and layout of the view.
    /// 
    /// This property defines the UI for the main interaction, which includes:
    /// - An image (`bipImage`) that responds to tap gestures by playing a sound and animating a scale effect.
    /// - A button using `PhotosPicker` that allows the user to select a photo from their library. When a new photo is selected,
    ///   it attempts to load the image and update `bipImage` accordingly.
    /// - The layout is arranged vertically with spacing, and appropriate paddings are applied.
    /// - Uses SwiftUI's view composition to handle user input, audio playback, and image updates reactively.
    var body: some View {
        VStack {
            Spacer()
         bipImage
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
            
            PhotosPicker(selection: $selectedPhoto) {
                Label("Photo Library", systemImage:"photo.on.rectangle" )
            }
            .onChange(of: selectedPhoto) {
                Task{
                    guard let selectedImage = try await selectedPhoto?.loadTransferable(type: Image.self)else{
                        print("ERROR: Couldn't get Image LoadTransferable")
                        return
                        
                    }
                    bipImage  = selectedImage
                }
               
                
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
