import SwiftUI

struct PlantDone: View {
    var body: some View {
        ZStack {
            // =========================
            // 1️⃣ Black background
            // =========================
            Color.black
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // =========================
                // 2️⃣ Header
                // =========================
                HStack {
                    Text(currentTime())
                        .font(.subheadline)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    HStack(spacing: 5) {
                        Image(systemName: "wifi")
                        Image(systemName: "battery.100")
                    }
                    .foregroundColor(.white)
                }
                .padding(.horizontal)
                .padding(.top, 50) // notch spacing
                
                // =========================
                // 3️⃣ Rounded Page with Text at Top-Left
                // =========================
                VStack(alignment: .leading, spacing: 10) {
                    // Text positioned at top-left
                    Text("Add Your Plant")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                        .padding(.top, 20) // top padding inside page
                    
                 
                    
                    Spacer() // pushes content up, keeps text at top
                }
                .padding(.horizontal) // space from sides
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.gray.opacity(0.92))
                .cornerRadius(30, corners: [.topLeft, .topRight])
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

// =========================
// 4️⃣ Helper for rounding specific corners
// =========================
struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

#Preview {
    PlantDone()
}
