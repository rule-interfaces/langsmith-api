public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts3.V1.Sso.EmailVerification {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Confirm: Confirm.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts3.V1.Sso.EmailVerification.Confirm.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.Sso.EmailVerification.Confirm: HTTP.Interface {}

extension LangSmithContracts3.V1.Sso.EmailVerification.Confirm.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sso/email-verification/confirm"
        HTTP.Body.json(LangSmithContracts3.V1.Sso.EmailVerification.Confirm.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts3.V1.Sso.EmailVerification.Confirm {
    public enum RequestValues {}
}

extension LangSmithContracts3.V1.Sso.EmailVerification.Confirm.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}
