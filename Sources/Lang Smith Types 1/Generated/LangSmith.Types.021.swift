public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIKeyCreateResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var shortKey: String
        public var description: String
        public var key: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var readOnly: Bool?
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var workspaceNames: [String]?
        public var defaultWorkspaceName: String?
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var accessScope: LangSmith.APIKeyCreateResponse.AccessScope?
        public var createdBy: String?
        public var isTracingKey: Bool?
        public var workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var canDelete: Bool?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            shortKey: String,
            description: String,
            key: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            readOnly: Bool? = nil,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            workspaceNames: [String]? = nil,
            defaultWorkspaceName: String? = nil,
            roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accessScope: LangSmith.APIKeyCreateResponse.AccessScope? = nil,
            createdBy: String? = nil,
            isTracingKey: Bool? = nil,
            workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            canDelete: Bool? = nil
        ) {
            self.id = id
            self.shortKey = shortKey
            self.description = description
            self.key = key
            self.createdAt = createdAt
            self.readOnly = readOnly
            self.lastUsedAt = lastUsedAt
            self.expiresAt = expiresAt
            self.revokedAt = revokedAt
            self.workspaceNames = workspaceNames
            self.defaultWorkspaceName = defaultWorkspaceName
            self.roleId = roleId
            self.orgRoleId = orgRoleId
            self.accessScope = accessScope
            self.createdBy = createdBy
            self.isTracingKey = isTracingKey
            self.workspaceIds = workspaceIds
            self.canDelete = canDelete
        }
    }
}

extension LangSmith.APIKeyCreateResponse.AccessScope {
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

extension LangSmith.APIKeyCreateResponse {
    public enum AccessScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case workspace
        case other(String)
    }
}
