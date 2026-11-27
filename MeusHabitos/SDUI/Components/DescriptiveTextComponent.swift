import SwiftUI

struct DescriptiveTextData: Decodable {
    let title: String
    let text: String
}

struct DescriptiveTextComponent: View {
    let data: DescriptiveTextData
    
    var body: some View {
        VStack {
            Text(data.title)
                .font(.system(size: 14, weight: .bold, design: .default))
                .multilineTextAlignment(.leading)
            Text(data.text)
                .font(.system(size: 12, weight: .regular, design: .default))
                .multilineTextAlignment(.leading)
        }
    }
}

//#Preview {
//    DescriptiveTextComponent(data: DescriptiveTextData(text: "Explore"))
//}

#Preview("Light") {
    VStack {
        DescriptiveTextComponent(data: DescriptiveTextData(title: "Título", text: "Explore"))
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    VStack {
        DescriptiveTextComponent(data: DescriptiveTextData(title: "Título", text: "Explore"))
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.dark)
}
