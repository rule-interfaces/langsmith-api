public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identity: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var readOnly: Bool
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var roleName: String?
        public var accessScope: LangSmith.Identity.AccessScope?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            readOnly: Bool,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            roleName: String? = nil,
            accessScope: LangSmith.Identity.AccessScope? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.createdAt = createdAt
            self.userId = userId
            self.lsUserId = lsUserId
            self.readOnly = readOnly
            self.tenantId = tenantId
            self.roleId = roleId
            self.roleName = roleName
            self.accessScope = accessScope
        }
    }
}

extension LangSmith.Identity.AccessScope {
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

extension LangSmith.Identity {
    public enum AccessScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case workspace
        case other(String)
    }
}
