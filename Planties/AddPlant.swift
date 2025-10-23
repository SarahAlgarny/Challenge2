//import SwiftUI
//
//struct PlantReminder: Identifiable {
//    let id = UUID()
//    var name: String
//    var room: String
//    var light: String
//    var wateringDays: String
//    var waterAmount: String
//    var isWatered: Bool = false
//}
//
//struct TodayReminder: View {
//    @State private var reminders: [PlantReminder] = [
//        PlantReminder(name: "Pothos", room: "Bedroom", light: "Full sun", wateringDays: "Every day", waterAmount: "40 ml"),
//        PlantReminder(name: "Monstera", room: "Living Room", light: "Partial sun", wateringDays: "Every 3 days", waterAmount: "100 ml"),
//        PlantReminder(name: "Fiddle Leaf", room: "Office", light: "Bright light", wateringDays: "Every 2 days", waterAmount: "80 ml")
//    ]
//    
//    private var progress: Double {
//        guard !reminders.isEmpty else { return 0 }
//        let wateredCount = reminders.filter { $0.isWatered }.count
//        return Double(wateredCount) / Double(reminders.count)
//    }
//    
//    var body: some View {
//        ZStack {
//            Color.black.ignoresSafeArea()
//            
//            VStack(alignment: .leading, spacing: 20) {
//                Text("My Plants 🌱")
//                    .foregroundColor(.white)
//                    .font(.system(size: 33, weight: .bold))
//                
//                Divider().background(Color.gray.opacity(0.5))
//                
//                Text("Your plants are waiting for a sip 💧")
//                    .foregroundColor(.white)
//                    .font(.system(size: 18))
//                
//                ProgressView(value: progress)
//                    .tint(.blue)
//                    .padding(.trailing, 50)
//                
//                ScrollView {
//                    VStack(alignment: .leading, spacing: 20) {
//                        ForEach($reminders) { $reminder in
//                            PlantRow(
//                                name: reminder.name,
//                                room: reminder.room,
//                                light: reminder.light,
//                                waterAmount: reminder.waterAmount,
//                                isWatered: $reminder.isWatered
//                            )
//                        }
//                    }
//                }
//                
//                Spacer()
//            }
//            .padding()
//        }
//    }
//}
//
//struct PlantRow: View {
//    var name: String
//    var room: String
//    var light: String
//    var waterAmount: String
//    @Binding var isWatered: Bool
//    
//    var body: some View {
//        VStack(alignment: .leading) {
//            Text("in \(room)")
//                .foregroundColor(.gray)
//                .font(.caption)
//            
//            HStack {
//                Button(action: {
//                    isWatered.toggle()
//                }) {
//                    Circle()
//                        .stroke(isWatered ? Color.green : Color.gray, lineWidth: 2)
//                        .background(Circle().fill(isWatered ? Color.green.opacity(0.3) : Color.clear))
//                        .frame(width: 20, height: 20)
//                }
//                
//                Text(name)
//                    .foregroundColor(.white)
//                    .font(.title3)
//                
//                Spacer()
//                
//                Label(light, systemImage: "sun.max.fill")
//                    .foregroundColor(.yellow)
//                    .font(.caption)
//                
//                Label(waterAmount, systemImage: "drop.fill")
//                    .foregroundColor(.blue)
//                    .font(.caption)
//            }
//        }
//        .padding(.vertical, 5)
//    }
//}
//
//#Preview {
//    TodayReminder()
//}
