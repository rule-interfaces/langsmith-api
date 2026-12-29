public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1.Sso {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmailLookup: EmailLookup.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts3.V1.Sso.EmailLookup.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> [LangSmith.SSOProviderSlim]
        }
    }
}

extension LangSmithContracts3.V1.Sso.EmailLookup: HTTP.Interface {}

extension LangSmithContracts3.V1.Sso.EmailLookup.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sso/email-lookup"
        HTTP.Body.json(LangSmithContracts3.V1.Sso.EmailLookup.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts3.V1.Sso.EmailLookup {
    public enum RequestValues {}
}

extension LangSmithContracts3.V1.Sso.EmailLookup.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}
