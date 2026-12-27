import Foundation

/// The bug report form on GitHub with what the app knows filled in. The user reviews and submits it there; the app sends nothing itself.
public enum ProblemReport {
    /// The names are field ids in .github/ISSUE_TEMPLATE/bug_report.yml. Released versions keep using them, so don't rename those.
    public static func url(appVersion: String, settings: DiagnosticsSection = Controller.savedSettingsSection(), system: SystemInfo = .current) -> URL {
        var form = URLComponents(string: "https://github.com/ZheMaxy/FlickOff/issues/new")!
        form.queryItems = [
            URLQueryItem(name: "template", value: "bug_report.yml"),
            URLQueryItem(name: "mac", value: system.model),
            URLQueryItem(name: "macos", value: system.osVersion),
            URLQueryItem(name: "version", value: appVersion),
            URLQueryItem(name: "settings", value: settings.text.split(separator: "\n").joined(separator: ", ")),
        ]
        return form.url!
    }
}
