import SwiftUI

struct DetailView : View {
    let title: String
    let value: Int
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
                   HStack {
                       Text(title.capitalized)
                           .foregroundColor(.gray)
                       Spacer()
                       Text("\(value)")
                           .fontWeight(.bold)
                   }
                   ProgressView(value: Double(value), total: 100)
        }
        
    }
}
