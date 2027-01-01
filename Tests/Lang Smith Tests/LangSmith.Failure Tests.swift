import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Lang_Smith
import Testing

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
#endif

@Suite struct `LangSmith.Failure Tests` {}

extension `LangSmith.Failure Tests` {
    @Test
    func `a refusal is written as it is read`() throws {
        let failure = LangSmith.Failure.refused(.badRequest, code: "parse_error", reason: "bad filter")
        var response = HTTP.Router.Response(status: .ok)
        try LangSmith.Failure.refusal.serialize(failure, into: &response)

        #expect(try LangSmith.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a reply that cannot be read fails as unreadable`() async {
        let api = LangSmith.API(sending: { _ in
            HTTP.Router.Response(status: .ok, headers: [], content: "Bad Gateway".utf8.map(Byte.init(bitPattern:)))
        })

        await #expect(throws: LangSmith.Failure.unreadable) {
            _ = try await LangSmith.Path(api).v1.datasets.list()
        }
    }

    #if HTTPClient
        @Test
        func `a call that reaches no server fails as unreachable`() async {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable }

            await #expect(throws: LangSmith.Failure.unreachable) {
                _ = try await LangSmith.Path(LangSmith.API(over: network)).v1.datasets.list()
            }
        }
    #endif
}
