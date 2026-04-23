import Foundation

class GitConfigService {
    static let shared = GitConfigService()
    
    private init() {}
    
    func setProfile(_ profile: GitHubProfile) -> Bool {
        let nameResult = runGitConfig(key: "user.name", value: profile.gitName)
        let emailResult = runGitConfig(key: "user.email", value: profile.gitEmail)
        
        return nameResult && emailResult
    }
    
    func getCurrentConfig() -> (name: String?, email: String?) {
        let name = runGitConfigRead(key: "user.name")
        let email = runGitConfigRead(key: "user.email")
        return (name, email)
    }
    
    private func runGitConfig(key: String, value: String) -> Bool {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/git")
        process.arguments = ["config", "--global", key, value]
        
        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = pipe
        
        do {
            try process.run()
            process.waitUntilExit()
            return process.terminationStatus == 0
        } catch {
            return false
        }
    }
    
    private func runGitConfigRead(key: String) -> String? {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/git")
        process.arguments = ["config", "--global", key]
        
        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = pipe
        
        do {
            try process.run()
            process.waitUntilExit()
            
            let data = pipe.fileHandleForReading.readDataToEndOfFile()
            return String(data: data, encoding: .utf8)?.trimmingCharacters(in: .whitespacesAndNewlines)
        } catch {
            return nil
        }
    }
}
