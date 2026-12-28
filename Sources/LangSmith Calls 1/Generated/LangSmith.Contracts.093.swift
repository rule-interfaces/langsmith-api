public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LangSmithContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var authorize: LangSmithContracts.API.Oauth.Authorize { get }
            var client: LangSmithContracts.API.Oauth.Client { get }
            var device: LangSmithContracts.API.Oauth.Device { get }
            var register: LangSmithContracts.API.Oauth.Register { get }
            var revoke: LangSmithContracts.API.Oauth.Revoke { get }
            var token: LangSmithContracts.API.Oauth.Token { get }
        }
    }
}

extension LangSmithContracts.API.Oauth: HTTP.Interface {}
