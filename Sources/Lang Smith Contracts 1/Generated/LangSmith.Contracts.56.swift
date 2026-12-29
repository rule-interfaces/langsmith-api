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
    public struct LoginMethods: LoginMethods.Interface, Sendable {
        public protocol Interface {
            func update(_ request: LangSmithContracts1.V1.Orgs.Current.LoginMethods.Request.Update) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts1.V1.Orgs.Current.LoginMethods: HTTP.Interface {}

extension LangSmithContracts1.V1.Orgs.Current.LoginMethods.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/orgs/current/login-methods"
        HTTP.Body.json(LangSmithContracts1.V1.Orgs.Current.LoginMethods.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Orgs.Current.LoginMethods {
    public enum Request {}
}

extension LangSmithContracts1.V1.Orgs.Current.LoginMethods.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ssoOnly: Bool?
        public var oidcLoginEnabled: Bool?

        public init(ssoOnly: Bool? = nil, oidcLoginEnabled: Bool? = nil) {
            self.ssoOnly = ssoOnly
            self.oidcLoginEnabled = oidcLoginEnabled
        }
    }
}
