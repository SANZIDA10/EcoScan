import Foundation

enum JSONLoader {
    static func load<T: Decodable>(_ fileName: String, as type: T.Type) -> T? {
        guard let url = Bundle.main.url(forResource: fileName, withExtension: "json") else {
            print("JSON file not found in bundle: \(fileName).json (check Target Membership)")
            return nil
        }
        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            print("JSON parsing error in \(fileName): \(error)")
            return nil
        }
    }
}
