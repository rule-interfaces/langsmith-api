public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.Orgs.Current.Scim {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func list() async throws(LangSmith.Failure) -> [LangSmith.ScimScimTokenResponse]
            func create(_ request: LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Request.Create) async throws(LangSmith.Failure) -> LangSmith.ScimScimTokenSensitiveResponse
            func get(scimTokenId: String) async throws(LangSmith.Failure) -> LangSmith.ScimScimTokenResponse
            func update(scimTokenId: String, _ request: LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Request.Update) async throws(LangSmith.Failure) -> LangSmith.ScimScimTokenResponse
            func delete(scimTokenId: String) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/orgs/current/scim/tokens"
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/orgs/current/scim/tokens"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Request.Create.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/orgs/current/scim/tokens"
        \.scimTokenId
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/orgs/current/scim/tokens"
        \.scimTokenId
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/orgs/current/scim/tokens"
        \.scimTokenId
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
        }
    }
}

extension LangSmithContracts4.V1.Platform.Orgs.Current.Scim.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
        }
    }
}
