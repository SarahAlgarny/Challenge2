//
//  PlantReminder.swift
//  Planties
//
//  Created by ساره القرني on 01/05/1447 AH.
//

import SwiftUI

struct PlantReminder: Identifiable {
    let id = UUID()
    var name: String
    var room: String
    var light: String
    var wateringDays: String
    var waterAmount: String
    var isWatered: Bool = false
}

class ReminderViewModel: ObservableObject {
    @Published var reminders: [PlantReminder] = []
    
    func addReminder(_ reminder: PlantReminder) {
        reminders.append(reminder)
    }
}

struct SetReminder: View {
    @StateObject private var viewModel = ReminderViewModel()
    
    @State private var plantName = ""
    @State private var room = "Bedroom"
    @State private var light = "Full sun"
    @State private var wateringDays = "Every day"
    @State private var waterAmount = "20–50 ml"
    
    @State private var navigateToToday = false
    
    // Options for dropdowns
    let roomOptions = ["Bedroom", "Living Room", "Office", "Kitchen"]
    let lightOptions = ["Full sun", "Partial sun", "Shade", "Indirect"]
    let wateringOptions = ["Every day", "Every 2 days", "Every 3 days", "Weekly"]
    let waterAmountOptions = ["20–50 ml", "50–100 ml", "100–150 ml", "150–200 ml"]
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(spacing: 25) {
                    // HEADER
                    HStack {
                        Image(systemName: "xmark")
                            .foregroundColor(.white)
                        Spacer()
                        Text("Set Reminder")
                            .foregroundColor(.white)
                            .font(.headline)
                        Spacer()
                        Button(action: {
                            let newReminder = PlantReminder(
                                name: plantName.isEmpty ? "Unknown Plant" : plantName,
                                room: room,
                                light: light,
                                wateringDays: wateringDays,
                                waterAmount: waterAmount
                            )
                            viewModel.addReminder(newReminder)
                            navigateToToday = true
                        }) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                                .font(.system(size: 24))
                        }
                    }
                    .padding(.horizontal)
                    
                    // FORM
                    VStack(spacing: 20) {
                        TextField("Plant Name | Pothos", text: $plantName)
                            .padding()
                            .background(Color.gray.opacity(0.15))
                            .cornerRadius(10)
                            .foregroundColor(.white)
                        
                        PickerRow(title: "Room", selection: $room, options: roomOptions)
                        PickerRow(title: "Light", selection: $light, options: lightOptions)
                        PickerRow(title: "Watering Days", selection: $wateringDays, options: wateringOptions)
                        PickerRow(title: "Water Amount", selection: $waterAmount, options: waterAmountOptions)
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                    
                    // Navigation to TodayReminder
                    NavigationLink(destination: TodayReminder(viewModel: viewModel),
                                   isActive: $navigateToToday) {
                        EmptyView()
                    }
                }
            }
        }
    }
}
// Reusable Picker Row
struct PickerRow: View {
    var title: String
    @Binding var selection: String
    var options: [String]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title)
                .foregroundColor(.white)
            Menu {
                ForEach(options, id: \.self) { option in
                    Button(option) {
                        selection = option
                    }
                }
            } label: {
                HStack {
                    Text(selection)
                        .foregroundColor(.gray)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .foregroundColor(.gray)
                }
                .padding()
                .background(Color.gray.opacity(0.15))
                .cornerRadius(10)
            }
        }
    }
}

#Preview {
    SetReminder()
}
