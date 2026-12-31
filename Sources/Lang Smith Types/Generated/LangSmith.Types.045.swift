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
    public struct ServiceAccountDetail: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var kind: LangSmith.ServiceAccountDetail.Kind
        public var accessScope: LangSmith.ServiceAccountDetail.AccessScope
        public var defaultWorkspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lifecycle: LangSmith.ServiceAccountDetail.Lifecycle?
        public var organizationIdentityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var apiKeys: [LangSmith.APIKeyGetResponse]?
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            kind: LangSmith.ServiceAccountDetail.Kind,
            accessScope: LangSmith.ServiceAccountDetail.AccessScope,
            defaultWorkspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lifecycle: LangSmith.ServiceAccountDetail.Lifecycle? = nil,
            organizationIdentityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            apiKeys: [LangSmith.APIKeyGetResponse]? = nil,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.name = name
            self.organizationId = organizationId
            self.kind = kind
            self.accessScope = accessScope
            self.defaultWorkspaceId = defaultWorkspaceId
            self.lifecycle = lifecycle
            self.organizationIdentityId = organizationIdentityId
            self.roleId = roleId
            self.orgRoleId = orgRoleId
            self.workspaceIds = workspaceIds
            self.apiKeys = apiKeys
            self.lastUsedAt = lastUsedAt
        }
    }
}

extension LangSmith.ServiceAccountDetail.Lifecycle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "KEY_MANAGED": .keyManaged
            case "INDEPENDENT": .independent
            case "AGENT_MANAGED": .agentManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keyManaged: "KEY_MANAGED"
        case .independent: "INDEPENDENT"
        case .agentManaged: "AGENT_MANAGED"
        case .other(let value): value
        }
    }
}

extension LangSmith.ServiceAccountDetail.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVICE": .service
            case "TRACING": .tracing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .service: "SERVICE"
        case .tracing: "TRACING"
        case .other(let value): value
        }
    }
}

extension LangSmith.ServiceAccountDetail.AccessScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "workspace": .workspace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "organization"
        case .workspace: "workspace"
        case .other(let value): value
        }
    }
}

extension LangSmith.ServiceAccountDetail {
    public enum Lifecycle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keyManaged
        case independent
        case agentManaged
        case other(String)
    }
}

extension LangSmith.ServiceAccountDetail {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case service
        case tracing
        case other(String)
    }
}

extension LangSmith.ServiceAccountDetail {
    public enum AccessScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case workspace
        case other(String)
    }
}
