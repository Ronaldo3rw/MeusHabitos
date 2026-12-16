import SwiftUI

struct LoadingButtonView: View {
    
    var action: () -> Void
    var text: String
    var showProgress: Bool = false
    var disable: Bool = false
    
    var body: some View {
        ZStack {
            Button(action: {
                action()
            }, label: {
                Text(showProgress ? " " : text)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .padding(.horizontal, 16)
                    .font(Font.system(.title3).bold())
                    .background(disable ? Color("lightGreen") : Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(8.0)
            }).disabled(disable || showProgress)
            ProgressView()
                .progressViewStyle(CircularProgressViewStyle())
                .opacity(showProgress ? 1 : 0)
        }
    }
}

// MARK: - PREVIEW

#Preview("Light") {
    VStack {
        LoadingButtonView(action: {
            print("Helooooo 13")
        }, text: "Entrar",
           showProgress: true,
           disable: false)
    }
    .padding()
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .preferredColorScheme(.light)
}

#Preview("Dark") {
    VStack {
        LoadingButtonView(action: {
            print("Helooooo 13")
        },text: "Entrar", showProgress: false, disable: false)
    }
    .padding()
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .preferredColorScheme(.dark)
}
