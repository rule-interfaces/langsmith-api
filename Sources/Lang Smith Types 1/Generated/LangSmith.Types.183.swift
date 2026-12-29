public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OauthDeviceTarget: Hashable, Sendable, JSON.Coded {
        public var account: String?
        public var organizationId: String?
        public var user: String?
        public var workspaceId: String?

        public init(account: String? = nil, organizationId: String? = nil, user: String? = nil, workspaceId: String? = nil) {
            self.account = account
            self.organizationId = organizationId
            self.user = user
            self.workspaceId = workspaceId
        }
    }
}
