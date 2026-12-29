public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1.Sso {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func list(ssoLoginSlug: String) async throws(LangSmith.Failure) -> [LangSmith.SSOProviderSlim]
        }
    }
}

extension LangSmithContracts3.V1.Sso.Settings: HTTP.Interface {}

extension LangSmithContracts3.V1.Sso.Settings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sso/settings"
        \.ssoLoginSlug
    }
}
