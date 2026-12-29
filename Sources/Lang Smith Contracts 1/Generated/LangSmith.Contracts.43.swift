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
    public struct PaymentMethod: PaymentMethod.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangSmithContracts1.V1.Orgs.Current.PaymentMethod.Request.Create) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.PaymentMethod: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.PaymentMethod.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/current/payment-method"
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Current.PaymentMethod.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.PaymentMethod {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.PaymentMethod.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var billingInfo: LangSmith.StripeCustomerBillingInfo
        public var setupIntent: String

        public init(billingInfo: LangSmith.StripeCustomerBillingInfo, setupIntent: String) {
            self.billingInfo = billingInfo
            self.setupIntent = setupIntent
        }
    }
}
