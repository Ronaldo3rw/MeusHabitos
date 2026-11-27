import SwiftUI

struct WidgetHeaderView: View {
    let header: String
    
    var body: some View {
        HStack {
            Text(header)
                .font(.system(size: 16, weight: .semibold, design: .default))
            
            Spacer()
        }
    }
}

//#Preview {
//    WidgetHeaderView(header: "Teste")
//}
