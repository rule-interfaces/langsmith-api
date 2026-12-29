public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts.API.WellKnown {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OauthAuthorizationServer: OauthAuthorizationServer.Interface, Sendable {
        public protocol Interface {
            func get() async throws(LangSmith.Failure) -> LangSmith.OauthAuthorizationServerMetadata
        }
    }
}

extension LangSmithContracts.API.WellKnown.OauthAuthorizationServer: HTTP.Interface {}

extension LangSmithContracts.API.WellKnown.OauthAuthorizationServer.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        ".well-known/oauth-authorization-server"
    }
}
