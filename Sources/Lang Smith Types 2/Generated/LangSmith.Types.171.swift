public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserGroupsUserGroupWorkspaceMember: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(createdAt: String, identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.createdAt = createdAt
            self.identityId = identityId
            self.workspaceId = workspaceId
        }
    }
}
