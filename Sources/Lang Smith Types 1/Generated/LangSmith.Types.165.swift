public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgsWorkspaceMembership: Hashable, Sendable, JSON.Coded {
        public var roleId: String?
        public var roleName: String?
        public var workspaceId: String?
        public var workspaceName: String?

        public init(roleId: String? = nil, roleName: String? = nil, workspaceId: String? = nil, workspaceName: String? = nil) {
            self.roleId = roleId
            self.roleName = roleName
            self.workspaceId = workspaceId
            self.workspaceName = workspaceName
        }
    }
}
