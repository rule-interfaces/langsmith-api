public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationMembers: Hashable, Sendable, JSON.Coded {
        public var organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var members: [LangSmith.OrgMemberIdentity]
        public var pending: [LangSmith.OrgPendingIdentity]

        public init(organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, members: [LangSmith.OrgMemberIdentity], pending: [LangSmith.OrgPendingIdentity]) {
            self.organizationId = organizationId
            self.members = members
            self.pending = pending
        }
    }
}
