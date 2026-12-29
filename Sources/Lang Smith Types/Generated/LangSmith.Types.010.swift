public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantMembers: Hashable, Sendable, JSON.Coded {
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var members: [LangSmith.MemberIdentity]
        public var pending: [LangSmith.PendingIdentity]

        public init(tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, members: [LangSmith.MemberIdentity], pending: [LangSmith.PendingIdentity]) {
            self.tenantId = tenantId
            self.members = members
            self.pending = pending
        }
    }
}
