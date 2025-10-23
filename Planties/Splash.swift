////
////  ContentView.swift
////  Planties
////
////  Created by ساره القرني on 27/04/1447 AH.
////
//
//import SwiftUI
//
//struct Splash: View {
//    var body: some View {
//        ZStack {
//            // 1. Black background
//            Color.black
//                .ignoresSafeArea()
//            
//            // 2. Your image or other content
//            Image("Plant")
//                .resizable()
//                .scaledToFit()
//                .frame(maxWidth: 300, maxHeight: 300)
//                .offset(x: 0, y: -100)
//            
//            Button(action: {
//                // what happens when pressed
//                print("Button tapped!")
//            }) {
//                Text("Set Plant Reminder")
//                    .font(.headline)            // text style
//                    .foregroundColor(.white)    // text color
//                    .frame(width: 280, height: 50) // button size
//                    .background(Color(red: 0.361, green: 0.957, blue: 0.776))    // background color
//                    .cornerRadius(90)           // rounded corners
//                    .offset(x:0, y: 164)
//            }
//
//            
//            
//        }
//        .frame(maxWidth: .infinity, maxHeight: .infinity)
//    }
//    
//}
//
//#Preview {
//    Splash()
//}
//
//  ContentView.swift
//  Planties
//
//  Created by ساره القرني on 27/04/1447 AH.
//

import SwiftUI

struct Splash: View {
    var body: some View {
        NavigationStack {
            ZStack {
                // 1. Black background
                Color.black
                    .ignoresSafeArea()
                
                // 2. Your image
                Image("Plant")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: 300, maxHeight: 300)
                    .offset(y: -100)
                
                // ✅ Navigation button
                NavigationLink(destination: SetReminder()) {
                    Text("Set Plant Reminder")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(width: 280, height: 50)
                        .background(Color(red: 0.361, green: 0.957, blue: 0.776))
                        .cornerRadius(90)
                        .offset(y: 164)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

#Preview {
    Splash()
}
