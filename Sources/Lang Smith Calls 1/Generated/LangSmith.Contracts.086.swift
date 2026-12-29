public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Client: Client.Interface, Sendable {
        public protocol Interface {
            func get(clientId: String) async throws(LangSmith.Failure) -> LangSmith.OauthClientPublicMetadata
        }
    }
}

extension LangSmithContracts.API.Oauth.Client: HTTP.Interface {}

extension LangSmithContracts.API.Oauth.Client.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "oauth/client"
        \.clientId
    }
}
