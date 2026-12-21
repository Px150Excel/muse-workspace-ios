import SwiftUI
import WebKit

struct Account: Identifiable, Codable, Hashable {
    var id = UUID()
    var name: String
}

final class AccountStore: ObservableObject {
    @Published var accounts: [Account] = [] {
        didSet { save() }
    }
    private let key = "accounts"

    init() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([Account].self, from: data) {
            accounts = decoded
        } else {
            accounts = [Account(name: "Akun 1")]
            save()
        }
    }

    private func save() {
        if let data = try? JSONEncoder().encode(accounts) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
}

struct ContentView: View {
    @StateObject private var store = AccountStore()
    @State private var showingAdd = false
    @State private var newName = ""

    var body: some View {
        NavigationStack {
            List {
                ForEach(store.accounts) { account in
                    NavigationLink(value: account) {
                        Label(account.name, systemImage: "person.crop.circle")
                    }
                }
                .onDelete { offsets in
                    for index in offsets {
                        let account = store.accounts[index]
                        if #available(iOS 17.0, *) {
                            WKWebsiteDataStore.remove(forIdentifier: account.id) { _ in }
                        }
                    }
                    store.accounts.remove(atOffsets: offsets)
                }
            }
            .navigationTitle("Muse Workspace")
            .navigationDestination(for: Account.self) { account in
                AccountWebView(account: account)
                    .navigationTitle(account.name)
                    .navigationBarTitleDisplayMode(.inline)
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        newName = "Akun \(store.accounts.count + 1)"
                        showingAdd = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .alert("Akun Baru", isPresented: $showingAdd) {
                TextField("Nama akun", text: $newName)
                Button("Tambah") {
                    let name = newName.trimmingCharacters(in: .whitespaces)
                    store.accounts.append(Account(name: name.isEmpty ? "Akun" : name))
                }
                Button("Batal", role: .cancel) {}
            } message: {
                Text("Setiap akun punya sesi login terpisah.")
            }
        }
    }
}

struct AccountWebView: UIViewRepresentable {
    let account: Account

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        if #available(iOS 17.0, *) {
            // Sesi login terpisah per akun
            config.websiteDataStore = WKWebsiteDataStore(forIdentifier: account.id)
        }
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.allowsBackForwardNavigationGestures = true
        webView.load(URLRequest(url: URL(string: "https://muse.ai")!))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
