public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts3.V1.Mcp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tools: Tools.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangSmithContracts3.V1.Mcp.Tools.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.McpToolsResponse
            func delete(_ query: LangSmithContracts3.V1.Mcp.Tools.Request.DeleteQuery) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.Mcp.Tools: HTTP.Interface {}

extension LangSmithContracts3.V1.Mcp.Tools.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/mcp/tools"
        HTTP.Query.form(LangSmithContracts3.V1.Mcp.Tools.Request.GetQuery.self)
    }
}

extension LangSmithContracts3.V1.Mcp.Tools.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/mcp/tools"
        HTTP.Query.form(LangSmithContracts3.V1.Mcp.Tools.Request.DeleteQuery.self)
    }
}

extension LangSmithContracts3.V1.Mcp.Tools {
    public enum Request {}
}

extension LangSmithContracts3.V1.Mcp.Tools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var url: String
        public var oauthProviderId: String?
        public var lsUserId: String?
        public var agentId: String?
        public var forceRefresh: Bool?

        public init(url: String, oauthProviderId: String? = nil, lsUserId: String? = nil, agentId: String? = nil, forceRefresh: Bool? = nil) {
            self.url = url
            self.oauthProviderId = oauthProviderId
            self.lsUserId = lsUserId
            self.agentId = agentId
            self.forceRefresh = forceRefresh
        }
    }
}

extension LangSmithContracts3.V1.Mcp.Tools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var url: String
        public var oauthProviderId: String?
        public var lsUserId: String?

        public init(url: String, oauthProviderId: String? = nil, lsUserId: String? = nil) {
            self.url = url
            self.oauthProviderId = oauthProviderId
            self.lsUserId = lsUserId
        }
    }
}
