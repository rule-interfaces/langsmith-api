public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sso: Sso.Interface, Sendable {
        public protocol Interface {
            var emailVerification: LangSmithContracts3.V1.Sso.EmailVerification { get }
            var settings: LangSmithContracts3.V1.Sso.Settings { get }
            var emailLookup: LangSmithContracts3.V1.Sso.EmailLookup { get }
        }
    }
}

extension LangSmithContracts3.V1.Sso: HTTP.Interface {}
