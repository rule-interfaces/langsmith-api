public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.McpVendors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            func get(vendorSlug: String) async throws(LangSmith.Failure) -> LangSmith.McpVendorsArcadeAccountResponseList
        }
    }
}

extension LangSmithContracts4.V1.Platform.McpVendors.Account: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.McpVendors.Account.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/mcp-vendors"
        \.vendorSlug
        "account"
    }
}
