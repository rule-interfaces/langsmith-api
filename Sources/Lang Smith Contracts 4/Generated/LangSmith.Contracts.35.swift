public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            func get() async throws(LangSmith.Failure) -> LangSmith.OauthOAuthClientListResponse
            func create(_ request: LangSmithContracts4.V1.Platform.Oauth.Clients.Request.Create) async throws(LangSmith.Failure) -> LangSmith.OauthOAuthClientCredentialsResponse
            func get(id: String) async throws(LangSmith.Failure) -> LangSmith.OauthOAuthClientView
            func update(id: String, _ request: LangSmithContracts4.V1.Platform.Oauth.Clients.Request.Update) async throws(LangSmith.Failure) -> LangSmith.OauthOAuthClientView
            func delete(id: String) async throws(LangSmith.Failure)
            func rotateSecret(id: String) async throws(LangSmith.Failure) -> LangSmith.OauthOAuthClientCredentialsResponse
        }
    }
}

extension LangSmithContracts4.V1.Platform.Oauth.Clients: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Oauth.Clients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/oauth/clients"
    }
}

extension LangSmithContracts4.V1.Platform.Oauth.Clients.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/oauth/clients"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Oauth.Clients.Request.Create.self)
    }
}

extension LangSmithContracts4.V1.Platform.Oauth.Clients.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/oauth/clients"
        \.id
    }
}

extension LangSmithContracts4.V1.Platform.Oauth.Clients.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/oauth/clients"
        \.id
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Oauth.Clients.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.Oauth.Clients.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/oauth/clients"
        \.id
    }
}

extension LangSmithContracts4.V1.Platform.Oauth.Clients.RotateSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/oauth/clients"
        \.id
        "rotate-secret"
    }
}

extension LangSmithContracts4.V1.Platform.Oauth.Clients {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Oauth.Clients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var allowedScopes: [String]?
        public var clientName: String?
        public var clientType: String?
        public var clientUri: String?
        public var grantTypes: [String]?
        public var logoUri: String?
        public var policyUri: String?
        public var redirectUris: [String]?
        public var tosUri: String?

        public init(
            allowedScopes: [String]? = nil,
            clientName: String? = nil,
            clientType: String? = nil,
            clientUri: String? = nil,
            grantTypes: [String]? = nil,
            logoUri: String? = nil,
            policyUri: String? = nil,
            redirectUris: [String]? = nil,
            tosUri: String? = nil
        ) {
            self.allowedScopes = allowedScopes
            self.clientName = clientName
            self.clientType = clientType
            self.clientUri = clientUri
            self.grantTypes = grantTypes
            self.logoUri = logoUri
            self.policyUri = policyUri
            self.redirectUris = redirectUris
            self.tosUri = tosUri
        }
    }
}

extension LangSmithContracts4.V1.Platform.Oauth.Clients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var allowedScopes: [String]?
        public var clientName: String?
        public var clientUri: String?
        public var disabled: Bool?
        public var logoUri: String?
        public var policyUri: String?
        public var redirectUris: [String]?
        public var tosUri: String?

        public init(
            allowedScopes: [String]? = nil,
            clientName: String? = nil,
            clientUri: String? = nil,
            disabled: Bool? = nil,
            logoUri: String? = nil,
            policyUri: String? = nil,
            redirectUris: [String]? = nil,
            tosUri: String? = nil
        ) {
            self.allowedScopes = allowedScopes
            self.clientName = clientName
            self.clientUri = clientUri
            self.disabled = disabled
            self.logoUri = logoUri
            self.policyUri = policyUri
            self.redirectUris = redirectUris
            self.tosUri = tosUri
        }
    }
}
