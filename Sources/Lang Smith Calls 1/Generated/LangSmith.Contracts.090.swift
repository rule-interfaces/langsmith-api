public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts.API.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Register: Register.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts.API.Oauth.Register.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> LangSmith.OauthClientRegistrationResponse
        }
    }
}

extension LangSmithContracts.API.Oauth.Register: HTTP.Interface {}

extension LangSmithContracts.API.Oauth.Register.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth/register"
        HTTP.Body.json(LangSmithContracts.API.Oauth.Register.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts.API.Oauth.Register {
    public enum RequestValues {}
}

extension LangSmithContracts.API.Oauth.Register.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var clientName: String?
        public var clientUri: String?
        public var grantTypes: [String]?
        public var logoUri: String?
        public var policyUri: String?
        public var redirectUris: [String]?
        public var responseTypes: [String]?
        public var scope: String?
        public var tokenEndpointAuthMethod: String?
        public var tosUri: String?

        public init(
            clientName: String? = nil,
            clientUri: String? = nil,
            grantTypes: [String]? = nil,
            logoUri: String? = nil,
            policyUri: String? = nil,
            redirectUris: [String]? = nil,
            responseTypes: [String]? = nil,
            scope: String? = nil,
            tokenEndpointAuthMethod: String? = nil,
            tosUri: String? = nil
        ) {
            self.clientName = clientName
            self.clientUri = clientUri
            self.grantTypes = grantTypes
            self.logoUri = logoUri
            self.policyUri = policyUri
            self.redirectUris = redirectUris
            self.responseTypes = responseTypes
            self.scope = scope
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.tosUri = tosUri
        }
    }
}
