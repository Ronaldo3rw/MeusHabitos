import Foundation

enum SplashUIState {
    case loading
    case goToSignInScreen
    case goToSignUpScreen
    case goToHomeScreen
    case error(String)
}
