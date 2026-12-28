public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts3.V1.Sso {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmailVerification: EmailVerification.Interface, Sendable {
        public protocol Interface {
            var send: LangSmithContracts3.V1.Sso.EmailVerification.Send { get }
            var status: LangSmithContracts3.V1.Sso.EmailVerification.Status { get }
            var confirm: LangSmithContracts3.V1.Sso.EmailVerification.Confirm { get }
        }
    }
}

extension LangSmithContracts3.V1.Sso.EmailVerification: HTTP.Interface {}
