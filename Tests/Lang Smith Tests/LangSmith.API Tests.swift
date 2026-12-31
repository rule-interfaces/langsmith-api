import Byte
import HTTP
import HTTP_Router
import IETF_RFC_9110
import Lang_Smith
import Testing

@Suite struct `LangSmith.API Tests` {}

extension `LangSmith.API Tests` {
    static func answering(_ status: IETF.RFC.`9110`.Status, _ text: Swift.String) -> LangSmith.API {
        LangSmith.API(sending: { _ in
            HTTP.Router.Response(status: status, headers: [], content: text.utf8.map(Byte.init(bitPattern:)))
        })
    }

    @Test
    func `a key and an identifier made from a string are written as that string`() {
        let text = Swift.String(repeating: "a", count: 3)

        #expect(LangSmith.Key(text).description == text)
        #expect(LangSmith.Workspace.ID(text).description == text)
        #expect(LangSmith.Organization.ID(text).description == text)
    }

    @Test(
        arguments: [
            (#"{"detail":"Dataset not found"}"#, nil, "Dataset not found"),
            (#"{"detail":[{"loc":["body","name"],"msg":"Field required","type":"missing"}]}"#, nil, "Field required"),
            (#"{"detail":{"error":"NotReady","message":"the sandbox is starting"}}"#, nil, "the sandbox is starting"),
            (#"{"error":"unauthorized"}"#, nil, "unauthorized"),
            (#"{"type":"about:blank","title":"Bad Request","status":400,"code":"parse_error","detail":"bad filter"}"#, "parse_error", "bad filter"),
        ] as [(Swift.String, Swift.String?, Swift.String)]
    )
    func `a refusal is read with its code and its reason, in each shape the vendor answers`(
        body: Swift.String,
        code: Swift.String?,
        reason: Swift.String
    ) async {
        let api = Self.answering(.notFound, body)

        await #expect(throws: LangSmith.Failure.refused(.notFound, code: code, reason: reason)) {
            _ = try await LangSmith.Path(api).v1.datasets.list()
        }
    }

    @Test
    func `the parts of an ingestion go under the names given and are read back`() throws {
        let file = { (name: Swift.String) in HTTP.Body.Multipart.File(name: name, content: []) }
        let call = LangSmith.API.Call.v1(
            .runs(
                .multipart(
                    .create(
                        .init(
                            postRunId: ["post.1": file("a")],
                            postRunIdInputs: ["post.1.inputs": file("b")],
                            attachmentRunIdFilename: ["attachment.1.a.txt": file("c")]
                        )
                    )
                )
            )
        )
        var sent = try LangSmith.API.router.request(for: call)
        let text = Swift::String(decoding: (sent.content ?? []).map(\.bitPattern), as: UTF8.self)

        #expect(sent.method == .post)
        #expect(sent.target.reference == "/api/v1/runs/multipart")
        #expect(text.contains(#"name="post.1""#))
        #expect(text.contains(#"name="post.1.inputs""#))
        #expect(text.contains(#"name="attachment.1.a.txt""#))
        #expect(!text.contains("{run_id}"))
        #expect(try LangSmith.API.router.parse(&sent) == call)
    }

    @Test
    func `the events of a streamed query are read until the end event`() async throws {
        let events = "event: data\ndata: []\n\nevent: end\ndata: \n\n"
        let api = LangSmith.API(sending: { _ in
            HTTP.Router.Response(
                status: .ok,
                headers: [.init(name: .contentType, value: .init(unchecked: "text/event-stream"))],
                content: events.utf8.map(Byte.init(bitPattern:))
            )
        })

        var names: [Swift.String] = []
        for try await event in try await LangSmith.Path(api).v2.runs.query.stream() {
            names.append("\(event.event)")
        }
        #expect(names == ["data", "end"])
    }
}
