public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaygroundSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var settings: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var options: LangSmith.PlaygroundSavedOptions?
        public var name: String?
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var description: String?
        public var settingsType: LangSmith.PlaygroundSettingsResponse.SettingsType?
        public var createdByLsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var updatedByLsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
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
        public var oauthTokenEndpointAuthMethod: LangSmith.PlaygroundSettingsResponse.OauthTokenEndpointAuthMethod?
        public var oauthParams: [String: [String]]?
        public var oauthHeaders: [String: [String]]?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            settings: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            options: LangSmith.PlaygroundSavedOptions? = nil,
            name: String? = nil,
            organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            description: String? = nil,
            settingsType: LangSmith.PlaygroundSettingsResponse.SettingsType? = nil,
            createdByLsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedByLsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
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
            oauthTokenEndpointAuthMethod: LangSmith.PlaygroundSettingsResponse.OauthTokenEndpointAuthMethod? = nil,
            oauthParams: [String: [String]]? = nil,
            oauthHeaders: [String: [String]]? = nil
        ) {
            self.id = id
            self.settings = settings
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.options = options
            self.name = name
            self.organizationId = organizationId
            self.description = description
            self.settingsType = settingsType
            self.createdByLsUserId = createdByLsUserId
            self.updatedByLsUserId = updatedByLsUserId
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

extension LangSmith.PlaygroundSettingsResponse.SettingsType {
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

extension LangSmith.PlaygroundSettingsResponse.OauthTokenEndpointAuthMethod {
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

extension LangSmith.PlaygroundSettingsResponse {
    public enum SettingsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complex
        case simple
        case other(String)
    }
}

extension LangSmith.PlaygroundSettingsResponse {
    public enum OauthTokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecretBasic
        case clientSecretPost
        case other(String)
    }
}
