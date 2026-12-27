import Foundation
import Testing
@testable import TouchBarKit

@Suite("Problem report")
struct ProblemReportTests {
    private let url = ProblemReport.url(
        appVersion: "1.2.0 (5)",
        settings: DiagnosticsSection(title: "FlickOff settings", text: "mode: manual\nlevel: 80%"),
        system: SystemInfo(osVersion: "macOS 27.2.0 (26C1)", model: "MacBookPro17,1")
    )

    @Test func fillsInWhatTheAppKnows() throws {
        let items = try #require(URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems)
        #expect(url.absoluteString.hasPrefix("https://github.com/ZheMaxy/FlickOff/issues/new?"))
        #expect(items.map(\.value) == ["bug_report.yml", "MacBookPro17,1", "macOS 27.2.0 (26C1)", "1.2.0 (5)", "mode: manual, level: 80%"])
    }

    /// GitHub silently ignores a parameter that names no field.
    @Test func everyValueHasItsFieldInTheForm() throws {
        let items = try #require(URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems)
        let root = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
        let template = try #require(items.first { $0.name == "template" }?.value)
        let form = try String(contentsOf: root.appendingPathComponent(".github/ISSUE_TEMPLATE/\(template)"), encoding: .utf8)
        for item in items where item.name != "template" {
            #expect(form.contains("    id: \(item.name)\n"), "no field for \(item.name)")
        }
    }
}
