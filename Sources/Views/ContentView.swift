import SwiftUI

struct ContentView: View {
    @StateObject private var store = ProfileStore()
    @State private var showingAddSheet = false
    @State private var currentGitName: String?
    @State private var currentGitEmail: String?
    
    var body: some View {
        VStack(spacing: 0) {
            headerView
            
            if store.profiles.isEmpty {
                emptyStateView
            } else {
                profilesListView
            }
            
            Spacer()
            
            statusBarView
        }
        .frame(minWidth: 400, minHeight: 500)
        .onAppear {
            refreshCurrentConfig()
        }
        .sheet(isPresented: $showingAddSheet) {
            AddProfileView(store: store)
        }
    }
    
    private var headerView: some View {
        HStack {
            Text("SHIFT")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.accentColor)
            Spacer()
            Button {
                showingAddSheet = true
            } label: {
                Image(systemName: "plus.circle.fill")
                    .font(.title2)
            }
            .buttonStyle(.plain)
        }
        .padding()
        .background(Color(nsColor: .windowBackgroundColor))
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 16) {
            Spacer()
            Image(systemName: "person.crop.circle.badge.plus")
                .font(.system(size: 48))
                .foregroundColor(.secondary)
            Text("No profiles yet")
                .font(.headline)
                .foregroundColor(.secondary)
            Text("Add your first GitHub profile to get started")
                .font(.subheadline)
                .foregroundColor(.secondary)
            Button("Add Profile") {
                showingAddSheet = true
            }
            .buttonStyle(.borderedProminent)
            Spacer()
        }
    }
    
    private var profilesListView: some View {
        List {
            ForEach(store.profiles) { profile in
                ProfileRowView(profile: profile, isActive: profile.isActive)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        switchToProfile(profile)
                    }
                    .contextMenu {
                        Button("Delete", role: .destructive) {
                            deleteProfile(profile)
                        }
                    }
            }
        }
        .listStyle(.inset)
    }
    
    private var statusBarView: some View {
        VStack(spacing: 4) {
            Divider()
            HStack {
                if let active = store.activeProfile() {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                    Text("Using \"\(active.name)\"")
                        .font(.subheadline)
                } else {
                    Image(systemName: "circle")
                        .foregroundColor(.secondary)
                    Text("No active profile")
                        .font(.subheadline)
                }
                Spacer()
                if let name = currentGitName, let email = currentGitEmail {
                    Text("\(name) <\(email)>")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
        .background(Color(nsColor: .windowBackgroundColor))
    }
    
    private func switchToProfile(_ profile: GitHubProfile) {
        if GitConfigService.shared.setProfile(profile) {
            store.setActive(profile)
            refreshCurrentConfig()
        }
    }
    
    private func deleteProfile(_ profile: GitHubProfile) {
        store.remove(profile)
    }
    
    private func refreshCurrentConfig() {
        let config = GitConfigService.shared.getCurrentConfig()
        currentGitName = config.name
        currentGitEmail = config.email
    }
}

struct ProfileRowView: View {
    let profile: GitHubProfile
    let isActive: Bool
    
    var body: some View {
        HStack {
            Circle()
                .fill(isActive ? Color.green : Color.gray.opacity(0.3))
                .frame(width: 10, height: 10)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(profile.name)
                    .font(.headline)
                Text(profile.gitEmail)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            if isActive {
                Text("ACTIVE")
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(Color.green.opacity(0.2))
                    .cornerRadius(4)
            }
        }
        .padding(.vertical, 4)
    }
}
