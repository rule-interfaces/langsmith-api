public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var costs: LangSmithContracts.API.V2.Sandboxes.Usage.Costs { get }
            func get() async throws(LangSmith.Failure) -> LangSmith.SandboxesUsageResponse
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Usage: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sandboxes/usage"
    }
}
