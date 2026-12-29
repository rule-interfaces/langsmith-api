import Byte
import Lang_Smith
import Lang_Smith_Test_Support
import Testing

@Suite struct `LangSmith.API.Laws Tests` {}

extension `LangSmith.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: LangSmith.API.Call = .v1(.info(.get(.init())))
        let api = LangSmith.API(sending: { request in
            guard request.method == .get, request.target.reference == "/api/v1/info" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try LangSmith.API.router.request(for: call).target.reference == "/api/v1/info")
        #expect(try LangSmith.API.Laws.reads(call))
        _ = try await LangSmith.Path(api).v1.info.get()
    }
}
