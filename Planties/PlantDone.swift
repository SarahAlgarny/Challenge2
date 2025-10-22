//import SwiftUI
//
//struct PlantDone: View {
//    var body: some View {
//        ZStack {
//            
//            Color.black
//                .ignoresSafeArea()
//            
//            VStack(spacing: 0) {
//                //  Header
//                HStack {
//                    Text(currentTime())
//                        .font(.subheadline)
//                        .foregroundColor(.white)
//                    
//                    Spacer()
//                    
//                    HStack(spacing: 5) {
//                        Image(systemName: "wifi")
//                        Image(systemName: "battery.100")
//                    }
//                    .foregroundColor(.white)
//                }
//                .padding(.horizontal)
//                .padding(.top, 50) // notch spacing
//            
//                //  Rounded Page with Text at Top-Left
//                VStack(alignment: .leading, spacing: 10) {
//                    // Text positioned at top-left
//                    Text("")
//                        .font(.title)
//                        .fontWeight(.bold)
//                        .foregroundColor(.black)
//                        .padding(.top, 20) // top padding inside page
//                    
//                 
//                    
//                    Spacer() // pushes content up, keeps text at top
//                }
//                .padding(.horizontal) // space from sides
//                .frame(maxWidth: .infinity, maxHeight: .infinity)
//                .background(Color.gray.opacity(0.82))
//                .cornerRadius(30, corners: [.topLeft, .topRight])
//            }
//        }
//    }
//    
//    // Function to get current time
//    func currentTime() -> String {
//        let formatter = DateFormatter()
//        formatter.dateFormat = "h:mm a"
//        return formatter.string(from: Date())
//    }
//}
//
//// Helper for rounding specific corners
//struct RoundedCorner: Shape {
//    var radius: CGFloat = .infinity
//    var corners: UIRectCorner = .allCorners
//    
//    func path(in rect: CGRect) -> Path {
//        let path = UIBezierPath(
//            roundedRect: rect,
//            byRoundingCorners: corners,
//            cornerRadii: CGSize(width: radius, height: radius)
//        )
//        return Path(path.cgPath)
//    }
//}
//
//extension View {
//    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
//        clipShape(RoundedCorner(radius: radius, corners: corners))
//    }
//}
//
//#Preview {
//    PlantDone()
//}






//222222222222222222222222222222222222222222222222222222
import SwiftUI

struct SetReminderView: View {
    @Environment(\.dismiss) var dismiss
    @State private var plantName = "Pothos"
    @State private var room = "Bedroom"
    @State private var light = "Full sun"
    @State private var wateringDays = "Every day"
    @State private var waterAmount = "20-50 ml"
    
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
                        // Save action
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
                    
                    TextField("", text: $plantName)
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
                
                // Room and Light Section
                VStack(spacing: 0) {
                    // Room Row
                    HStack {
                        HStack(spacing: 12) {
                            Image(systemName: "location.fill")
                                .font(.system(size: 16))
                                .foregroundColor(.white)
                            Text("Room")
                                .foregroundColor(.white)
                                .font(.system(size: 15))
                        }
                        
                        Spacer()
                        
                        HStack(spacing: 8) {
                            Text(room)
                                .foregroundColor(.gray)
                                .font(.system(size: 15))
                            Image(systemName: "chevron.up.chevron.down")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.horizontal, 20)
                    .frame(height: 44)
                    
                    Divider()
                        .background(Color(white: 0.25))
                        .padding(.leading, 52)
                    
                    // Light Row
                    HStack {
                        HStack(spacing: 12) {
                            Image(systemName: "sun.max.fill")
                                .font(.system(size: 16))
                                .foregroundColor(.white)
                            Text("Light")
                                .foregroundColor(.white)
                                .font(.system(size: 15))
                        }
                        
                        Spacer()
                        
                        HStack(spacing: 8) {
                            Text(light)
                                .foregroundColor(.gray)
                                .font(.system(size: 15))
                            Image(systemName: "chevron.up.chevron.down")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.horizontal, 20)
                    .frame(height: 44)
                }
                .background(Color(white: 0.15))
                .cornerRadius(14)
                .padding(.horizontal, 16)
                .padding(.top, 24)
                
                // Watering Section
                VStack(spacing: 0) {
                    // Watering Days Row
                    HStack {
                        HStack(spacing: 12) {
                            Image(systemName: "drop.fill")
                                .font(.system(size: 16))
                                .foregroundColor(.white)
                            Text("Watering Days")
                                .foregroundColor(.white)
                                .font(.system(size: 15))
                        }
                        
                        Spacer()
                        
                        HStack(spacing: 8) {
                            Text(wateringDays)
                                .foregroundColor(.gray)
                                .font(.system(size: 15))
                            Image(systemName: "chevron.up.chevron.down")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.horizontal, 20)
                    .frame(height: 44)
                    
                    Divider()
                        .background(Color(white: 0.25))
                        .padding(.leading, 52)
                    
                    // Water Amount Row
                    HStack {
                        HStack(spacing: 12) {
                            Image(systemName: "drop.fill")
                                .font(.system(size: 16))
                                .foregroundColor(.white)
                            Text("Water")
                                .foregroundColor(.white)
                                .font(.system(size: 15))
                        }
                        
                        Spacer()
                        
                        HStack(spacing: 8) {
                            Text(waterAmount)
                                .foregroundColor(.gray)
                                .font(.system(size: 15))
                            Image(systemName: "chevron.up.chevron.down")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.horizontal, 20)
                    .frame(height: 44)
                }
                .background(Color(white: 0.15))
                .cornerRadius(14)
                .padding(.horizontal, 16)
                .padding(.top, 16)
                
                Spacer()
            }
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    SetReminderView()
}
//3333333333333333333333333333333333333333333
//
//import SwiftUI
//
//// MARK: - Model
//struct Plant: Identifiable, Hashable {
//    let id = UUID()
//    var name: String
//    var room: String
//    var light: String
//    var wateringDays: String
//    var waterAmount: String
//}
//
//// MARK: - PlantDone (Main Screen)
//struct PlantDone: View {
//    @State private var showAddPlant = false
//    @State private var plants: [Plant] = []
//    
//    var body: some View {
//        ZStack {
//            Color.black.ignoresSafeArea()
//            
//            VStack(spacing: 0) {
//                // Header
//                HStack {
//                    Text(currentTime())
//                        .font(.subheadline)
//                        .foregroundColor(.white)
//                    
//                    Spacer()
//                    
//                    HStack(spacing: 5) {
//                        Image(systemName: "wifi")
//                        Image(systemName: "battery.100")
//                    }
//                    .foregroundColor(.white)
//                }
//                .padding(.horizontal)
//                .padding(.top, 50)
//                
//                // Rounded Page
//                VStack(alignment: .leading, spacing: 16) {
//                    HStack {
//                        Text("My Plants")
//                            .font(.title2)
//                            .fontWeight(.bold)
//                            .foregroundColor(.black)
//                        
//                        Spacer()
//                        
//                        Button(action: {
//                            showAddPlant = true
//                        }) {
//                            Image(systemName: "plus.circle.fill")
//                                .foregroundColor(.green)
//                                .font(.system(size: 28))
//                        }
//                    }
//                    .padding(.top, 20)
//                    
//                    if plants.isEmpty {
//                        Text("No plants added yet 🌱")
//                            .foregroundColor(.gray)
//                            .padding(.top, 40)
//                    } else {
//                        List(plants, id: \.id) { plant in
//                            VStack(alignment: .leading, spacing: 4) {
//                                Text(plant.name)
//                                    .font(.headline)
//                                Text("\(plant.room) • \(plant.light) • \(plant.wateringDays) • \(plant.waterAmount)")
//                                    .font(.caption)
//                                    .foregroundColor(.gray)
//                            }
//                            .padding(6)
//                        }
//                        .scrollContentBackground(.hidden)
//                        .background(Color.clear)
//                    }
//                }
//                .padding(.horizontal)
//                .frame(maxWidth: .infinity, maxHeight: .infinity)
//                .background(Color.gray.opacity(0.82))
//                .cornerRadius(30, corners: [.topLeft, .topRight])
//            }
//        }
//        // Show Add Plant Sheet
//        .sheet(isPresented: $showAddPlant) {
//            SetReminderView { newPlant in
//                plants.append(newPlant)
//            }
//        }
//    }
//    
//    func currentTime() -> String {
//        let formatter = DateFormatter()
//        formatter.dateFormat = "h:mm a"
//        return formatter.string(from: Date())
//    }
//}
//
//// MARK: - Add Plant View
//struct SetReminderView: View {
//    @Environment(\.dismiss) var dismiss
//    
//    @State private var plantName = ""
//    @State private var room = "Bedroom"
//    @State private var light = "Full sun"
//    @State private var wateringDays = "Every day"
//    @State private var waterAmount = "20-50 ml"
//    
//    // Options
//    let rooms = ["Bedroom", "Living Room", "Balcony", "Kitchen"]
//    let lights = ["Full sun", "Partial shade", "Low light"]
//    let wateringOptions = ["Every day", "Every 2 days", "Twice a week", "Once a week"]
//    let waterAmounts = ["20-50 ml", "50-100 ml", "100-200 ml"]
//    
//    var onAdd: (Plant) -> Void
//    
//    var body: some View {
//        NavigationView {
//            ZStack {
//                Color.black.ignoresSafeArea()
//                
//                ScrollView {
//                    VStack(spacing: 24) {
//                        // Plant Name
//                        VStack(alignment: .leading) {
//                            Text("Plant Name")
//                                .foregroundColor(.white)
//                                .font(.system(size: 15))
//                            
//                            TextField("Enter name", text: $plantName)
//                                .padding()
//                                .background(Color(white: 0.15))
//                                .cornerRadius(14)
//                                .foregroundColor(.white)
//                        }
//                        .padding(.horizontal, 16)
//                        
//                        // Pickers
//                        VStack(spacing: 16) {
//                            pickerRow(title: "Room", selection: $room, options: rooms)
//                            pickerRow(title: "Light", selection: $light, options: lights)
//                            pickerRow(title: "Watering Days", selection: $wateringDays, options: wateringOptions)
//                            pickerRow(title: "Water Amount", selection: $waterAmount, options: waterAmounts)
//                        }
//                        .padding(.horizontal, 16)
//                    }
//                    .padding(.top, 40)
//                }
//            }
//            .navigationTitle("Add Plant")
//            .navigationBarTitleDisplayMode(.inline)
//            .toolbar {
//                ToolbarItem(placement: .topBarLeading) {
//                    Button("Cancel") { dismiss() }
//                        .foregroundColor(.gray)
//                }
//                ToolbarItem(placement: .topBarTrailing) {
//                    Button {
//                        let newPlant = Plant(
//                            name: plantName.isEmpty ? "Unnamed Plant" : plantName,
//                            room: room,
//                            light: light,
//                            wateringDays: wateringDays,
//                            waterAmount: waterAmount
//                        )
//                        onAdd(newPlant)
//                        dismiss()
//                    } label: {
//                        Image(systemName: "checkmark.circle.fill")
//                            .foregroundColor(.green)
//                    }
//                }
//            }
//        }
//        .preferredColorScheme(.dark)
//    }
//    
//    // Reusable Picker Row
//    func pickerRow(title: String, selection: Binding<String>, options: [String]) -> some View {
//        VStack(alignment: .leading, spacing: 8) {
//            Text(title)
//                .foregroundColor(.white)
//                .font(.system(size: 15))
//            Picker(title, selection: selection) {
//                ForEach(options, id: \.self) { option in
//                    Text(option).tag(option)
//                }
//            }
//            .pickerStyle(.menu)
//            .frame(maxWidth: .infinity)
//            .padding()
//            .background(Color(white: 0.15))
//            .cornerRadius(14)
//        }
//    }
//}
//
//// MARK: - Rounded Corner Extension
//struct RoundedCorner: Shape {
//    var radius: CGFloat = .infinity
//    var corners: UIRectCorner = .allCorners
//    
//    func path(in rect: CGRect) -> Path {
//        let path = UIBezierPath(
//            roundedRect: rect,
//            byRoundingCorners: corners,
//            cornerRadii: CGSize(width: radius, height: radius)
//        )
//        return Path(path.cgPath)
//    }
//}
//
//extension View {
//    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
//        clipShape(RoundedCorner(radius: radius, corners: corners))
//    }
//}
//
//// MARK: - Preview
//#Preview {
//    PlantDone()
//}
//
