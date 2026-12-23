import Testing
import VaporTesting

@testable import App

@Suite("App")
struct AppTests {
    @Test("Index page renders")
    func indexPage() async throws {
        try await withApp(configure: configure) { app in
            try await app.testing().test(
                .GET,
                "",
                afterResponse: { res async in
                    #expect(res.status == .ok)
                    #expect(res.headers.contentType == .html)
                }
            )
        }
    }

    @Test("RSS feed renders")
    func rssFeed() async throws {
        try await withApp(configure: configure) { app in
            try await app.testing().test(
                .GET,
                "index.xml",
                afterResponse: { res async in
                    #expect(res.status == .ok)
                    #expect(
                        res.headers.contentType == .init(type: "application", subType: "rss+xml")
                    )
                }
            )
        }
    }

    @Test("JSON feed renders")
    func jsonFeed() async throws {
        try await withApp(configure: configure) { app in
            try await app.testing().test(
                .GET,
                "feed.json",
                afterResponse: { res async in
                    #expect(res.status == .ok)
                    #expect(
                        res.headers.contentType == .init(type: "application", subType: "feed+json")
                    )
                }
            )
        }
    }
}
