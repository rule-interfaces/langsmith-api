public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts1.V1.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Setup: Setup.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(LangSmith.Failure) -> LangSmith.StripeSetupIntentResponse
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.Setup: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.Setup.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/current/setup"
    }
}
