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
    public struct OpenidConfiguration: OpenidConfiguration.Interface, Sendable {
        public protocol Interface {
            func get() async throws(LangSmith.Failure) -> LangSmith.OauthOIDCProviderMetadata
        }
    }
}

extension LangSmithContracts.API.WellKnown.OpenidConfiguration: HTTP.Interface {}

extension LangSmithContracts.API.WellKnown.OpenidConfiguration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        ".well-known/openid-configuration"
    }
}

extension LangSmithContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WellKnown: WellKnown.Interface, Sendable {
        public protocol Interface {
            var oauthAuthorizationServer: LangSmithContracts.API.WellKnown.OauthAuthorizationServer { get }
            var openidConfiguration: LangSmithContracts.API.WellKnown.OpenidConfiguration { get }
        }
    }
}

extension LangSmithContracts.API.WellKnown: HTTP.Interface {}
