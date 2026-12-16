import Foundation
import SwiftUI

public struct DSButtonView: View {
    
    private let action: () -> Void
    private let text: String
    private let showProgress: Bool
    private let disable: Bool
    
    public init(
        action: @escaping () -> Void,
        text: String,
        showProgress: Bool = false,
        disable: Bool = false
    ) {
        self.action = action
        self.text = text
        self.showProgress = showProgress
        self.disable = disable
    }
    
    public var body: some View {
        ZStack {
            Button(action: {
                action()
            }, label: {
                Text(showProgress ? " " : text)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .padding(.horizontal, 16)
                    .font(Font.system(.title3).bold())
                    .background(disable ? Color(.gray) : Color.green)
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
        DSButtonView(action: {
            print("Helooooo")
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
        DSButtonView(action: {
            print("Helooooo")
        },text: "Entrar",
        showProgress: false,
        disable: false)
    }
    .padding()
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .preferredColorScheme(.dark)
}
