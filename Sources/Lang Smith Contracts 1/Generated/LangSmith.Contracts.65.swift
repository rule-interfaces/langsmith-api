public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types

extension LangSmithContracts1.V1.Orgs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Current: Current.Interface, Sendable {
        public protocol Interface {
            var modelPriceMap: LangSmithContracts1.V1.Orgs.Current.ModelPriceMap { get }
            var setup: LangSmithContracts1.V1.Orgs.Current.Setup { get }
            var info: LangSmithContracts1.V1.Orgs.Current.Info { get }
            var billing: LangSmithContracts1.V1.Orgs.Current.Billing { get }
            var dashboard: LangSmithContracts1.V1.Orgs.Current.Dashboard { get }
            var paymentMethod: LangSmithContracts1.V1.Orgs.Current.PaymentMethod { get }
            var businessInfo: LangSmithContracts1.V1.Orgs.Current.BusinessInfo { get }
            var plan: LangSmithContracts1.V1.Orgs.Current.Plan { get }
            var roles: LangSmithContracts1.V1.Orgs.Current.Roles { get }
            var members: LangSmithContracts1.V1.Orgs.Current.Members { get }
            var ssoSettings: LangSmithContracts1.V1.Orgs.Current.SsoSettings { get }
            var loginMethods: LangSmithContracts1.V1.Orgs.Current.LoginMethods { get }
            var user: LangSmithContracts1.V1.Orgs.Current.User { get }
            var stripeCheckoutSession: LangSmithContracts1.V1.Orgs.Current.StripeCheckoutSession { get }
            var serviceKeys: LangSmithContracts1.V1.Orgs.Current.ServiceKeys { get }
            var tracingKeys: LangSmithContracts1.V1.Orgs.Current.TracingKeys { get }
            var personalAccessTokens: LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens { get }
            var setDefaultSsoProvision: LangSmithContracts1.V1.Orgs.Current.SetDefaultSsoProvision { get }
            func get() async throws(LangSmith.Failure) -> LangSmith.Organization
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/current"
    }
}
