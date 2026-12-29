public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types

extension LangSmithContracts1.V1.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var usage: LangSmithContracts1.V1.Orgs.Current.Billing.Usage { get }
            var granularUsage: LangSmithContracts1.V1.Orgs.Current.Billing.GranularUsage { get }
            func get() async throws(LangSmith.Failure) -> LangSmith.OrganizationBillingInfo
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Billing: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.Billing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/current/billing"
    }
}
