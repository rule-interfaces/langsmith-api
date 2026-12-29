public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct McpVendors: McpVendors.Interface, Sendable {
        public protocol Interface {
            var account: LangSmithContracts4.V1.Platform.McpVendors.Account { get }
            var mcpServers: LangSmithContracts4.V1.Platform.McpVendors.McpServers { get }
            var settings: LangSmithContracts4.V1.Platform.McpVendors.Settings { get }
            var tools: LangSmithContracts4.V1.Platform.McpVendors.Tools { get }
            func get() async throws(LangSmith.Failure) -> LangSmith.McpVendorsListMcpVendorsResponse
            func get(vendorSlug: String) async throws(LangSmith.Failure) -> LangSmith.McpVendorsGetMcpVendorResponse
        }
    }
}

extension LangSmithContracts4.V1.Platform.McpVendors: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.McpVendors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/mcp-vendors"
    }
}

extension LangSmithContracts4.V1.Platform.McpVendors.GetVendorSlug: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/mcp-vendors"
        \.vendorSlug
    }
}
