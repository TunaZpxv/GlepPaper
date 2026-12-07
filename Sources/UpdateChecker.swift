import AppKit
import Foundation

// MARK: - UpdateChecker

final class UpdateChecker {

    /// Şu anki uygulama sürümü (Info.plist'ten okunur, yoksa "1.0")
    static var currentVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }

    /// GitHub latest-release API
    private static let apiURL = URL(string: "https://api.github.com/repos/TunaZpxv/PowerWall/releases/latest")!

    /// Başlatıldığında arkaplanda güncelleme kontrolü yapar.
    /// Güncelleme bulunursa `onUpdateAvailable` çağrılır (main thread'de).
    static func checkInBackground(onUpdateAvailable: @escaping (_ latestVersion: String, _ releaseURL: URL) -> Void) {
        Task.detached(priority: .background) {
            guard let (data, response) = try? await URLSession.shared.data(from: apiURL),
                  (response as? HTTPURLResponse)?.statusCode == 200,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let tag = json["tag_name"] as? String,
                  let htmlURL = json["html_url"] as? String,
                  let releaseURL = URL(string: htmlURL)
            else { return }

            let latest = tag.hasPrefix("v") ? String(tag.dropFirst()) : tag

            guard isNewer(latest, than: currentVersion) else { return }

            await MainActor.run {
                onUpdateAvailable(latest, releaseURL)
            }
        }
    }

    /// Basit semantik versiyon karşılaştırması (1.2.3 formatı)
    private static func isNewer(_ candidate: String, than current: String) -> Bool {
        let cv = versionComponents(current)
        let lv = versionComponents(candidate)
        for (c, l) in zip(cv, lv) {
            if l > c { return true }
            if l < c { return false }
        }
        return lv.count > cv.count
    }

    private static func versionComponents(_ v: String) -> [Int] {
        v.split(separator: ".").compactMap { Int($0) }
    }
}
