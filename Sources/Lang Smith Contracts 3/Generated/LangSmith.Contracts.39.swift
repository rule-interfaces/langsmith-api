public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1.UsageLimits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Org: Org.Interface, Sendable {
        public protocol Interface {
            var `default`: LangSmithContracts3.V1.UsageLimits.Org.Default { get }
            func list() async throws(LangSmith.Failure) -> [LangSmith.UsageLimit]
        }
    }
}

extension LangSmithContracts3.V1.UsageLimits.Org: HTTP.Interface {}

extension LangSmithContracts3.V1.UsageLimits.Org.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/usage-limits/org"
    }
}
