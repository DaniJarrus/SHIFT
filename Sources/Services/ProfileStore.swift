import Foundation

class ProfileStore: ObservableObject {
    @Published var profiles: [GitHubProfile] = []
    
    private let storageKey = "github_profiles"
    
    init() {
        load()
    }
    
    func load() {
        if let data = UserDefaults.standard.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode([GitHubProfile].self, from: data) {
            profiles = decoded
        }
    }
    
    func save() {
        if let encoded = try? JSONEncoder().encode(profiles) {
            UserDefaults.standard.set(encoded, forKey: storageKey)
        }
    }
    
    func add(_ profile: GitHubProfile) {
        profiles.append(profile)
        save()
    }
    
    func remove(_ profile: GitHubProfile) {
        profiles.removeAll { $0.id == profile.id }
        save()
    }
    
    func setActive(_ profile: GitHubProfile) {
        for i in profiles.indices {
            profiles[i].isActive = (profiles[i].id == profile.id)
        }
        save()
    }
    
    func activeProfile() -> GitHubProfile? {
        profiles.first { $0.isActive }
    }
}
