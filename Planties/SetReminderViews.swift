//
//  SetReminderViews.swift
//  Planties
//
//  Created by ساره القرني on 30/04/1447 AH.
//
import SwiftUI

// Define a model for Plant
struct Plant: Identifiable {
    let id = UUID()
    var name: String
    var room: String
    var light: String
    var wateringDays: String
    var waterAmount: String
}

struct SetReminderViews: View {
    @Environment(\.dismiss) var dismiss
    var onAdd: (Plant) -> Void   // 👈 closure to pass the plant back

    @State private var plantName = ""
    @State private var room = "Bedroom"
    @State private var light = "Full Sun"
    @State private var wateringDays = "Every Day"
    @State private var waterAmount = "20–50 ml"

    // Options for each field
    let roomOptions = ["Bedroom", "Living Room", "Kitchen", "Balcony"]
    let lightOptions = ["Full Sun", "Partial Sun", "Low Light"]
    let wateringOptions = ["Every Day", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]
    let waterAmountOptions = ["20–50 ml", "50–100 ml", "100–150 ml"]

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 20, weight: .medium))
                            .foregroundColor(.white)
                            .frame(width: 44, height: 44)
                    }

                    Spacer()

                    Text("Set Reminder")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)

                    Spacer()

                    Button(action: {
                        let newPlant = Plant(
                            name: plantName.isEmpty ? "Unnamed Plant" : plantName,
                            room: room,
                            light: light,
                            wateringDays: wateringDays,
                            waterAmount: waterAmount
                        )
                        onAdd(newPlant)
                        dismiss()
                    }) {
                        Image(systemName: "checkmark")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.black)
                            .frame(width: 44, height: 44)
                            .background(Color.green)
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)

                // Plant Name Field
                HStack {
                    Text("Plant Name")
                        .foregroundColor(.white)
                        .font(.system(size: 15))

                    TextField("Enter plant name", text: $plantName)
                        .foregroundColor(.gray)
                        .font(.system(size: 15))
                        .multilineTextAlignment(.trailing)
                }
                .padding(.horizontal, 20)
                .frame(height: 56)
                .background(Color(white: 0.15))
                .cornerRadius(14)
                .padding(.horizontal, 16)
                .padding(.top, 24)

                // Room Picker
                settingRow(title: "Room", icon: "location.fill", selection: $room, options: roomOptions)

                // Light Picker
                settingRow(title: "Light", icon: "sun.max.fill", selection: $light, options: lightOptions)

                // Watering Days Picker
                settingRow(title: "Watering Days", icon: "drop.fill", selection: $wateringDays, options: wateringOptions)

                // Water Amount Picker
                settingRow(title: "Water Amount", icon: "drop.fill", selection: $waterAmount, options: waterAmountOptions)

                Spacer()
            }
        }
        .preferredColorScheme(.dark)
    }

    // Custom row view for each option
    @ViewBuilder
    func settingRow(title: String, icon: String, selection: Binding<String>, options: [String]) -> some View {
        Menu {
            Picker(title, selection: selection) {
                ForEach(options, id: \.self) { option in
                    Text(option).tag(option)
                }
            }
        } label: {
            HStack {
                HStack(spacing: 12) {
                    Image(systemName: icon)
                        .font(.system(size: 16))
                        .foregroundColor(.white)
                    Text(title)
                        .foregroundColor(.white)
                        .font(.system(size: 15))
                }

                Spacer()

                HStack(spacing: 8) {
                    Text(selection.wrappedValue)
                        .foregroundColor(.gray)
                        .font(.system(size: 15))
                    Image(systemName: "chevron.up.chevron.down")
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                }
            }
            .padding(.horizontal, 20)
            .frame(height: 44)
            .background(Color(white: 0.15))
            .cornerRadius(14)
            .padding(.horizontal, 16)
            .padding(.top, 16)
        }
    }
}

#Preview {
    SetReminderViews { _ in }
}

