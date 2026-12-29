#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Lang_Smith
    import Lang_Smith_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `LangSmith Tests` {}

    extension `LangSmith Tests` {
        static let dataset =
            #"{"id":"3fa85f64-5717-4562-b3fc-2c963f66afa6","tenant_id":"7b1c2a90-1111-4562-b3fc-2c963f66afa6","name":"questions","#
            + #""session_count":0,"modified_at":"2026-12-28T10:00:00Z","data_type":"kv"}"#

        @Test
        func `the client sends a whole request to the region, with the key, the workspace and the organization`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: Self.dataset.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try LangSmith.client(
                at: LangSmith.origin(of: .eu),
                key: "key",
                workspace: "workspace",
                organization: "organization",
                over: network
            )

            let dataset = try await LangSmith.Path(LangSmith.API(over: client)).v1.datasets.create(name: "questions", description: "asked")
            let request = try #require(asked.withLock { $0.first })

            #expect(dataset.name == "questions")
            #expect(dataset.dataType == .kv)
            #expect(request.method == .post)
            #expect(request.target.reference == "https://eu.api.smith.langchain.com/api/v1/datasets")
            #expect(request.headers[LangSmith.Key.field].map(\.text) == ["key"])
            #expect(request.headers[LangSmith.Workspace.ID.field].map(\.text) == ["workspace"])
            #expect(request.headers[LangSmith.Organization.ID.field].map(\.text) == ["organization"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"name":"questions","description":"asked"}"#
            )
        }
    }
#endif
