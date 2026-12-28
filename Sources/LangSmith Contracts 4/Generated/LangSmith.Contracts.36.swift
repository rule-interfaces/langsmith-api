public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts4.V1.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var authorizedApps: LangSmithContracts4.V1.Platform.Oauth.AuthorizedApps { get }
            var clients: LangSmithContracts4.V1.Platform.Oauth.Clients { get }
        }
    }
}

extension LangSmithContracts4.V1.Platform.Oauth: HTTP.Interface {}
