public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PlaygroundSettings: PlaygroundSettings.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts3.V1.PlaygroundSettings.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.PlaygroundSettingsResponse]
            func create(_ request: LangSmithContracts3.V1.PlaygroundSettings.Request.Create) async throws(LangSmith.Failure) -> LangSmith.PlaygroundSettingsResponse
            func get(playgroundSettingsId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.PlaygroundSettingsResponse
            func update(
                playgroundSettingsId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts3.V1.PlaygroundSettings.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.PlaygroundSettingsResponse
            func delete(playgroundSettingsId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings: HTTP.Interface {}

extension LangSmithContracts3.V1.PlaygroundSettings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/playground-settings"
        HTTP.Query.form(LangSmithContracts3.V1.PlaygroundSettings.Request.ListQuery.self)
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/playground-settings"
        HTTP.Body.json(LangSmithContracts3.V1.PlaygroundSettings.Request.Create.self)
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/playground-settings"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/playground-settings"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts3.V1.PlaygroundSettings.Request.Update.self)
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/playground-settings"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings {
    public enum Request {}
}

extension LangSmithContracts3.V1.PlaygroundSettings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var scope: LangSmithContracts3.V1.PlaygroundSettings.Request.ListQuery.Scope?

        public init(scope: LangSmithContracts3.V1.PlaygroundSettings.Request.ListQuery.Scope? = nil) {
            self.scope = scope
        }
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var settings: JSON
        public var name: String?
        public var description: String?
        public var options: LangSmith.PlaygroundSavedOptions?
        public var settingsType: LangSmithContracts3.V1.PlaygroundSettings.Request.Create.SettingsType?
        public var scope: LangSmithContracts3.V1.PlaygroundSettings.Request.Create.Scope?
        public var oauthEnabled: Bool?
        public var oauthTokenUrl: String?
        public var oauthClientId: String?
        public var oauthClientSecret: String?
        public var oauthTokenEndpointAuthMethod: LangSmithContracts3.V1.PlaygroundSettings.Request.Create.OauthTokenEndpointAuthMethod?
        public var oauthParams: [String: [String]]?
        public var oauthHeaders: [String: [String]]?

        public init(
            settings: JSON,
            name: String? = nil,
            description: String? = nil,
            options: LangSmith.PlaygroundSavedOptions? = nil,
            settingsType: LangSmithContracts3.V1.PlaygroundSettings.Request.Create.SettingsType? = nil,
            scope: LangSmithContracts3.V1.PlaygroundSettings.Request.Create.Scope? = nil,
            oauthEnabled: Bool? = nil,
            oauthTokenUrl: String? = nil,
            oauthClientId: String? = nil,
            oauthClientSecret: String? = nil,
            oauthTokenEndpointAuthMethod: LangSmithContracts3.V1.PlaygroundSettings.Request.Create.OauthTokenEndpointAuthMethod? = nil,
            oauthParams: [String: [String]]? = nil,
            oauthHeaders: [String: [String]]? = nil
        ) {
            self.settings = settings
            self.name = name
            self.description = description
            self.options = options
            self.settingsType = settingsType
            self.scope = scope
            self.oauthEnabled = oauthEnabled
            self.oauthTokenUrl = oauthTokenUrl
            self.oauthClientId = oauthClientId
            self.oauthClientSecret = oauthClientSecret
            self.oauthTokenEndpointAuthMethod = oauthTokenEndpointAuthMethod
            self.oauthParams = oauthParams
            self.oauthHeaders = oauthHeaders
        }
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var settings: JSON?
        public var options: LangSmith.PlaygroundSavedOptions?
        public var availableInPlayground: Bool?
        public var availableInEvaluators: Bool?
        public var availableInAgentBuilder: Bool?
        public var availableInPolly: Bool?
        public var availableInInsightsHeavy: Bool?
        public var availableInInsightsLight: Bool?
        public var oauthEnabled: Bool?
        public var oauthTokenUrl: String?
        public var oauthClientId: String?
        public var oauthClientSecret: String?
        public var oauthTokenEndpointAuthMethod: LangSmithContracts3.V1.PlaygroundSettings.Request.Update.OauthTokenEndpointAuthMethod?
        public var oauthParams: [String: [String]]?
        public var oauthHeaders: [String: [String]]?

        public init(
            name: String? = nil,
            description: String? = nil,
            settings: JSON? = nil,
            options: LangSmith.PlaygroundSavedOptions? = nil,
            availableInPlayground: Bool? = nil,
            availableInEvaluators: Bool? = nil,
            availableInAgentBuilder: Bool? = nil,
            availableInPolly: Bool? = nil,
            availableInInsightsHeavy: Bool? = nil,
            availableInInsightsLight: Bool? = nil,
            oauthEnabled: Bool? = nil,
            oauthTokenUrl: String? = nil,
            oauthClientId: String? = nil,
            oauthClientSecret: String? = nil,
            oauthTokenEndpointAuthMethod: LangSmithContracts3.V1.PlaygroundSettings.Request.Update.OauthTokenEndpointAuthMethod? = nil,
            oauthParams: [String: [String]]? = nil,
            oauthHeaders: [String: [String]]? = nil
        ) {
            self.name = name
            self.description = description
            self.settings = settings
            self.options = options
            self.availableInPlayground = availableInPlayground
            self.availableInEvaluators = availableInEvaluators
            self.availableInAgentBuilder = availableInAgentBuilder
            self.availableInPolly = availableInPolly
            self.availableInInsightsHeavy = availableInInsightsHeavy
            self.availableInInsightsLight = availableInInsightsLight
            self.oauthEnabled = oauthEnabled
            self.oauthTokenUrl = oauthTokenUrl
            self.oauthClientId = oauthClientId
            self.oauthClientSecret = oauthClientSecret
            self.oauthTokenEndpointAuthMethod = oauthTokenEndpointAuthMethod
            self.oauthParams = oauthParams
            self.oauthHeaders = oauthHeaders
        }
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings.Request.ListQuery.Scope {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.PlaygroundSettings.Request.ListQuery {
    public enum Scope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case workspace
        case organization
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings.Request.Create.SettingsType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complex": .complex
            case "simple": .simple
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complex: "complex"
        case .simple: "simple"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings.Request.Create.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace": .workspace
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspace: "workspace"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings.Request.Create.OauthTokenEndpointAuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client_secret_basic": .clientSecretBasic
            case "client_secret_post": .clientSecretPost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientSecretBasic: "client_secret_basic"
        case .clientSecretPost: "client_secret_post"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings.Request.Create {
    public enum SettingsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complex
        case simple
        case other(String)
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings.Request.Create {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspace
        case organization
        case other(String)
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings.Request.Create {
    public enum OauthTokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecretBasic
        case clientSecretPost
        case other(String)
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings.Request.Update.OauthTokenEndpointAuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client_secret_basic": .clientSecretBasic
            case "client_secret_post": .clientSecretPost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientSecretBasic: "client_secret_basic"
        case .clientSecretPost: "client_secret_post"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts3.V1.PlaygroundSettings.Request.Update {
    public enum OauthTokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecretBasic
        case clientSecretPost
        case other(String)
    }
}
