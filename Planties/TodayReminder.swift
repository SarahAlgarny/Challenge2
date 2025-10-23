//
//  TodayReminder.swift
//  Planties
//
//  Created by ساره القرني on 01/05/1447 AH.
//


import SwiftUI

struct TodayReminder: View {
    @ObservedObject var viewModel: ReminderViewModel
    
    private var progress: Double {
        guard !viewModel.reminders.isEmpty else { return 0 }
        let wateredCount = viewModel.reminders.filter { $0.isWatered }.count
        return Double(wateredCount) / Double(viewModel.reminders.count)
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(alignment: .leading, spacing: 20) {
                    Text("My Plants 🌱")
                        .foregroundColor(.white)
                        .font(.system(size: 33, weight: .bold))
                    
                    Divider().background(Color.gray.opacity(0.5))
                    
                    Text("Your plants are waiting for a sip 💧")
                        .foregroundColor(.white)
                        .font(.system(size: 18))
                    
                    ProgressView(value: progress)
                        .tint(.blue)
                        .padding(.trailing, 50)
                    
                    ScrollView {
                        VStack(alignment: .leading, spacing: 20) {
                            ForEach($viewModel.reminders) { $reminder in
                                NavigationLink(destination: EditReminder(viewModel: viewModel, reminder: $reminder)) {
                                    PlantRow(
                                        name: reminder.name,
                                        room: reminder.room,
                                        light: reminder.light,
                                        waterAmount: reminder.waterAmount,
                                        isWatered: $reminder.isWatered
                                    )
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    Spacer()
                }
                .padding()
            }
            .navigationBarHidden(true)
        }
    }
}

struct PlantRow: View {
    var name: String
    var room: String
    var light: String
    var waterAmount: String
    @Binding var isWatered: Bool
    
    
 
    var body: some View {
        VStack(alignment: .leading) {
            Text("in \(room)")
                .foregroundColor(.gray)
                .font(.caption)
            
        
            
            
            HStack {
                Button(action: {
                    isWatered.toggle()
                }) {
                    Circle()
                        .stroke(isWatered ? Color.green : Color.gray, lineWidth: 2)
                        .background(Circle().fill(isWatered ? Color.green.opacity(0.3) : Color.clear))
                        .frame(width: 20, height: 20)
                }
                
                Text(name)
                    .foregroundColor(.white)
                    .font(.title3)
                
                Spacer()
                
                Label(light, systemImage: "sun.max.fill")
                    .foregroundColor(.yellow)
                    .font(.caption)
                
                Label(waterAmount, systemImage: "drop.fill")
                    .foregroundColor(.blue)
                    .font(.caption)
            }
            
        }
        .padding(.vertical, 5)
    }
}

#Preview {
    TodayReminder(viewModel: ReminderViewModel())
}
