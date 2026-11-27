import Foundation

enum StubbingError: Error {
    case fileNotFoumd
    case dataConversionFailure
}

enum Stubber: String {
    case dashboard = "dashboard"
    
    func getMockData() throws -> SDUIProvider {
        guard let file = Bundle.main.url(forResource: self.rawValue, withExtension: "json") else {
            throw StubbingError.fileNotFoumd
        }
        
        do {
            let data = try Data(contentsOf: file)
            let decodedData = try JSONDecoder().decode(SDUIProvider.self, from: data)
            return decodedData
        } catch {
            throw StubbingError.dataConversionFailure
        }
    }
}
