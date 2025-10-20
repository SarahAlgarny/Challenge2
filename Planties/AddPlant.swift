import SwiftUI

struct AddPlant: View {
    var body: some View {
        ZStack {
            // Full black background
            Color.black
                .ignoresSafeArea()
            
            VStack {
                // Header at the top
                HStack {
                    // Left: Time
                    Text(currentTime())
                        .font(.subheadline)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    // Right: WiFi, Battery icons
                    HStack(spacing: 5) {
                        Image(systemName: "wifi")
                        Image(systemName: "battery.100")
                    }
                    .foregroundColor(.white)
                }
                .padding(.horizontal)
                .padding(.top, 50) // space for notch
                
                Spacer() // pushes rest of content down
            }
            
        }
    }
    
    // Function to get current time
    func currentTime() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        return formatter.string(from: Date())
    }
}

#Preview {
    AddPlant()
}
