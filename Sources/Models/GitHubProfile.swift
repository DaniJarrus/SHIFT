import Foundation

struct GitHubProfile: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var gitName: String
    var gitEmail: String
    var isActive: Bool

    init(id: UUID = UUID(), name: String, gitName: String, gitEmail: String, isActive: Bool = false) {
        self.id = id
        self.name = name
        self.gitName = gitName
        self.gitEmail = gitEmail
        self.isActive = isActive
    }
}
