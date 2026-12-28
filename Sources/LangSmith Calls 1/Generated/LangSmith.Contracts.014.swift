public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Platform: Platform.Interface, Sendable {
        public protocol Interface {
            var bulkExports: LangSmithContracts.API.V2.Platform.BulkExports { get }
            var gatewayPolicies: LangSmithContracts.API.V2.Platform.GatewayPolicies { get }
        }
    }
}

extension LangSmithContracts.API.V2.Platform: HTTP.Interface {}
