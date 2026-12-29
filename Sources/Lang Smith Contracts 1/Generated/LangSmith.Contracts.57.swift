public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts1.V1.Orgs.Current.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LoginMethods: LoginMethods.Interface, Sendable {
        public protocol Interface {
            func list() async throws(LangSmith.Failure) -> [LangSmith.ProviderUserSlim]
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.User.LoginMethods: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.User.LoginMethods.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/orgs/current/user/login-methods"
    }
}
