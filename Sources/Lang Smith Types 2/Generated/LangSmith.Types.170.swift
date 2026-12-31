public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserGroupsUserGroupMemberStatus: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: LangSmith.UserGroupsUserGroupMemberStatus.Status
        public var description: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, status: LangSmith.UserGroupsUserGroupMemberStatus.Status, description: String? = nil) {
            self.id = id
            self.status = status
            self.description = description
        }
    }
}

extension LangSmith.UserGroupsUserGroupMemberStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATED": .created
            case "UNCHANGED": .unchanged
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "CREATED"
        case .unchanged: "UNCHANGED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension LangSmith.UserGroupsUserGroupMemberStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case unchanged
        case failed
        case other(String)
    }
}
