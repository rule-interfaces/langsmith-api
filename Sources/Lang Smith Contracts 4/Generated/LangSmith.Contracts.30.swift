public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types

extension LangSmithContracts4.V1.Platform.McpVendors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct McpServers: McpServers.Interface, Sendable {
        public protocol Interface {
            func list(
                vendorSlug: String,
                _ query: LangSmithContracts4.V1.Platform.McpVendors.McpServers.Request.ListQuery
            ) async throws(LangSmith.Failure) -> LangSmith.McpVendorsListMcpGatewaysResponse
        }
    }
}

extension LangSmithContracts4.V1.Platform.McpVendors.McpServers: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.McpVendors.McpServers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/mcp-vendors"
        \.vendorSlug
        "mcp-servers"
        HTTP.Query.form(LangSmithContracts4.V1.Platform.McpVendors.McpServers.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Platform.McpVendors.McpServers {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.McpVendors.McpServers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}
