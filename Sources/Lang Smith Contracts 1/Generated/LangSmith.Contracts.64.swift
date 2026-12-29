public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types

extension LangSmithContracts1.V1.Orgs.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SetDefaultSsoProvision: SetDefaultSsoProvision.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.SetDefaultSsoProvision: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.SetDefaultSsoProvision.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/orgs/current/set-default-sso-provision"
    }
}
