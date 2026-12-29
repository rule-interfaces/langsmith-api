public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Sandboxes.Commands {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                sandboxId: String,
                _ request: LangSmithContracts.API.V2.Sandboxes.Commands.Query.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> LangSmith.SandboxapiCommandHistoryQueryResponse
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Commands.Query: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Commands.Query.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes"
        \.sandboxId
        "commands/query"
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Commands.Query.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Commands.Query {
    public enum RequestValues {}
}

extension LangSmithContracts.API.V2.Sandboxes.Commands.Query.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var filters: LangSmith.SandboxapiCommandHistoryFilters?
        public var pageSize: Int64?
        public var since: String?

        public init(cursor: String? = nil, filters: LangSmith.SandboxapiCommandHistoryFilters? = nil, pageSize: Int64? = nil, since: String? = nil) {
            self.cursor = cursor
            self.filters = filters
            self.pageSize = pageSize
            self.since = since
        }
    }
}
