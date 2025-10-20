//
//  PlantiesApp.swift
//  Planties
//
//  Created by ساره القرني on 27/04/1447 AH.
//

import SwiftUI

@main
struct PlantiesApp: App {
    var body: some Scene {
        WindowGroup {
            Splash()
            AddPlant()
            PlantDone()
        }
    }
}
