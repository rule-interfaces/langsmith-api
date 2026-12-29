public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts1.V1.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StripeCheckoutSession: StripeCheckoutSession.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangSmithContracts1.V1.Orgs.Current.StripeCheckoutSession.Request.Create) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.StripeCheckoutSession: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.StripeCheckoutSession.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/current/stripe_checkout_session"
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Current.StripeCheckoutSession.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.StripeCheckoutSession {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.StripeCheckoutSession.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amountCents: Int64
        public var successPath: String

        public init(amountCents: Int64, successPath: String) {
            self.amountCents = amountCents
            self.successPath = successPath
        }
    }
}
