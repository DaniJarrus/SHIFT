import SwiftUI

struct AddProfileView: View {
    @ObservedObject var store: ProfileStore
    @Environment(\.dismiss) private var dismiss
    
    @State private var name: String = ""
    @State private var gitName: String = ""
    @State private var gitEmail: String = ""
    
    var body: some View {
        VStack(spacing: 20) {
            Text("New Profile")
                .font(.headline)
            
            Form {
                TextField("Profile Name", text: $name)
                    .textFieldStyle(.roundedBorder)
                
                TextField("Git User Name", text: $gitName)
                    .textFieldStyle(.roundedBorder)
                
                TextField("Git Email", text: $gitEmail)
                    .textFieldStyle(.roundedBorder)
            }
            .formStyle(.grouped)
            
            HStack {
                Button("Cancel") {
                    dismiss()
                }
                .buttonStyle(.bordered)
                
                Spacer()
                
                Button("Save") {
                    saveProfile()
                }
                .buttonStyle(.borderedProminent)
                .disabled(!isValid)
            }
        }
        .padding()
        .frame(width: 350, height: 280)
    }
    
    private var isValid: Bool {
        !name.isEmpty && !gitName.isEmpty && !gitEmail.isEmpty
    }
    
    private func saveProfile() {
        let profile = GitHubProfile(
            name: name,
            gitName: gitName,
            gitEmail: gitEmail
        )
        store.add(profile)
        dismiss()
    }
}
