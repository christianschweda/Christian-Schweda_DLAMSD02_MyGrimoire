import Foundation

enum DataLoadingError: Error {
    case fileNotFound(String)
}

extension Bundle {
    /// Liest eine JSON-Datei aus dem Bundle und wandelt sie in den gewünschten Typ um.
    func decode<T: Decodable>(_ type: T.Type, from fileName: String) throws -> T {
        guard let url = url(forResource: fileName, withExtension: "json") else {
            throw DataLoadingError.fileNotFound(fileName)
        }
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(T.self, from: data)
    }
}
