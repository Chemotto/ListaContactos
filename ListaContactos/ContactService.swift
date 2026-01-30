import Foundation

final class ContactService {
    enum ServiceError: Error { case noData }

    func fetchContacts(completion: @escaping (Result<[Contact], Error>) -> Void) {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/users") else {
            completion(.failure(URLError(.badURL)))
            return
        }
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else {
                completion(.failure(ServiceError.noData))
                return
            }
            do {
                let contacts = try JSONDecoder().decode([Contact].self, from: data)
                completion(.success(contacts))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
}
