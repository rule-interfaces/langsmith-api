public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicAuthMemberCreate: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var readOnly: Bool?
        public var roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var password: String?
        public var fullName: String?
        public var workspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            email: String,
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lsUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            readOnly: Bool? = nil,
            roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            password: String? = nil,
            fullName: String? = nil,
            workspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.email = email
            self.userId = userId
            self.lsUserId = lsUserId
            self.readOnly = readOnly
            self.roleId = roleId
            self.password = password
            self.fullName = fullName
            self.workspaceRoleId = workspaceRoleId
            self.workspaceIds = workspaceIds
        }
    }
}
