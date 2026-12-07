import AppKit
import Foundation

// MARK: - User Model

struct GlepUser {
    let uid: String
    let email: String
    var isPremium: Bool
    var premiumExpiresAt: Date?
}

// MARK: - AuthManager

final class AuthManager {
    static let shared = AuthManager()

    private let apiBase = "https://tunazpxv.com/api"
    private let defaults = UserDefaults.standard

    // Oturum bilgisi
    private(set) var currentUser: GlepUser?
    var idToken: String?

    var isLoggedIn: Bool { currentUser != nil && idToken != nil }
    var isPremium: Bool {
        guard let user = currentUser else { return false }
        guard user.isPremium else { return false }
        if let exp = user.premiumExpiresAt { return exp > Date() }
        return true
    }

    // Kayıtlı token
    private let tokenKey    = "glep_id_token"
    private let userUIDKey  = "glep_uid"
    private let userMailKey = "glep_email"

    private init() {
        loadSavedSession()
    }

    // MARK: - Deep link auth

    /// Uygulama başladığında oturum yoksa tarayıcıda login sayfasını aç
    func requireAuth(completion: @escaping (Bool) -> Void) {
        if isLoggedIn {
            // Token'ı sunucuyla doğrula
            verifyToken { [weak self] valid in
                if valid {
                    completion(true)
                } else {
                    self?.clearSession()
                    self?.openLoginPage()
                    completion(false)
                }
            }
        } else {
            openLoginPage()
            completion(false)
        }
    }

    func openLoginPage() {
        let url = URL(string: "https://tunazpxv.com/auth?app=gleppaper")!
        NSWorkspace.shared.open(url)
    }

    /// Deep link'ten gelen token'ı işle: gleppaper://auth?token=XXX
    func handleDeepLink(url: URL) {
        guard url.scheme == "gleppaper",
              url.host == "auth",
              let components = URLComponents(url: url, resolvingAgainstBaseURL: false),
              let tokenItem = components.queryItems?.first(where: { $0.name == "token" }),
              let token = tokenItem.value
        else { return }

        self.idToken = token
        defaults.set(token, forKey: tokenKey)
        fetchProfile(token: token)
    }

    // MARK: - Profile

    func fetchProfile(token: String) {
        guard let url = URL(string: "\(apiBase)/me") else { return }
        var req = URLRequest(url: url)
        req.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

        URLSession.shared.dataTask(with: req) { [weak self] data, _, _ in
            guard let data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let uid = json["uid"] as? String,
                  let email = json["email"] as? String
            else { return }

            let isPremium = json["is_premium"] as? Bool ?? false
            var expiresAt: Date? = nil
            if let expStr = json["premium_expires_at"] as? String {
                let fmt = ISO8601DateFormatter()
                expiresAt = fmt.date(from: expStr)
            }

            let user = GlepUser(uid: uid, email: email, isPremium: isPremium, premiumExpiresAt: expiresAt)
            DispatchQueue.main.async {
                self?.currentUser = user
                self?.defaults.set(uid, forKey: self?.userUIDKey ?? "")
                self?.defaults.set(email, forKey: self?.userMailKey ?? "")
                NotificationCenter.default.post(name: .authStateChanged, object: nil)
            }
        }.resume()
    }

    // MARK: - Token doğrulama

    private func verifyToken(completion: @escaping (Bool) -> Void) {
        guard let token = idToken,
              let url = URL(string: "\(apiBase)/verify") else { completion(false); return }
        var req = URLRequest(url: url)
        req.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        URLSession.shared.dataTask(with: req) { data, resp, _ in
            let valid = (resp as? HTTPURLResponse)?.statusCode == 200
            DispatchQueue.main.async { completion(valid) }
        }.resume()
    }

    // MARK: - Session

    private func loadSavedSession() {
        guard let token = defaults.string(forKey: tokenKey),
              let uid   = defaults.string(forKey: userUIDKey),
              let email = defaults.string(forKey: userMailKey)
        else { return }
        self.idToken = token
        self.currentUser = GlepUser(uid: uid, email: email, isPremium: false)
        // Premium durumu sunucudan tazele
        fetchProfile(token: token)
    }

    func clearSession() {
        currentUser = nil
        idToken = nil
        defaults.removeObject(forKey: tokenKey)
        defaults.removeObject(forKey: userUIDKey)
        defaults.removeObject(forKey: userMailKey)
        NotificationCenter.default.post(name: .authStateChanged, object: nil)
    }
}

extension Notification.Name {
    static let authStateChanged = Notification.Name("glep.authStateChanged")
}
