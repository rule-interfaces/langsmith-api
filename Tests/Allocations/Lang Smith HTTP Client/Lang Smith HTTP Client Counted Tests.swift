#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Lang_Smith
    import Lang_Smith_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Origin of a region`() {
            let region = LangSmith.Region.eu
            Self.record("LangSmith.origin(of:)", expected: 2) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try LangSmith.origin(of: region))
                } catch {}
            }
        }

        @Test
        func `Client with a key, a workspace and an organization`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://api.smith.langchain.com")
            let key: LangSmith.Key = "key"
            let workspace: LangSmith.Workspace.ID = "workspace"
            let organization: LangSmith.Organization.ID = "organization"
            Self.record("LangSmith.client(at:key:workspace:organization:over:)", expected: 19) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(
                        try LangSmith.client(at: origin, key: key, workspace: workspace, organization: organization, over: network)
                    )
                } catch {}
            }
        }
    }
#endif
