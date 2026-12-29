public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts3.V1.Sso.EmailVerification {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Send: Send.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts3.V1.Sso.EmailVerification.Send.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.Sso.EmailVerification.Send: HTTP.Interface {}

extension LangSmithContracts3.V1.Sso.EmailVerification.Send.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sso/email-verification/send"
        HTTP.Body.json(LangSmithContracts3.V1.Sso.EmailVerification.Send.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts3.V1.Sso.EmailVerification.Send {
    public enum RequestValues {}
}

extension LangSmithContracts3.V1.Sso.EmailVerification.Send.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var samlProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(email: String, samlProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.email = email
            self.samlProviderId = samlProviderId
        }
    }
}
