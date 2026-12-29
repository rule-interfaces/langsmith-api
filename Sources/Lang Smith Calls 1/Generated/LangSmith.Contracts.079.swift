public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var `public`: LangSmithContracts.API.Auth.Public { get }
        }
    }
}

extension LangSmithContracts.API.Auth: HTTP.Interface {}
