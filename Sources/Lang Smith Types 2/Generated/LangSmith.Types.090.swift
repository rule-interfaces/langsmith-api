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
    public struct UserGroupsUserGroupAccessPolicy: Hashable, Sendable, JSON.Coded {
        public var attachedAt: String
        public var description: String
        public var effect: LangSmith.UserGroupsUserGroupAccessPolicy.Effect
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            attachedAt: String,
            description: String,
            effect: LangSmith.UserGroupsUserGroupAccessPolicy.Effect,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.attachedAt = attachedAt
            self.description = description
            self.effect = effect
            self.id = id
            self.name = name
            self.expiresAt = expiresAt
            self.workspaceId = workspaceId
        }
    }
}

extension LangSmith.UserGroupsUserGroupAccessPolicy.Effect {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension LangSmith.UserGroupsUserGroupAccessPolicy {
    public enum Effect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}
