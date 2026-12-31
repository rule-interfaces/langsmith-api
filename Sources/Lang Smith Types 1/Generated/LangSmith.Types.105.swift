public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthnPublicAuthInfo: Hashable, Sendable, JSON.Coded {
        public var langsmithChatByokAllowed: Bool?
        public var langsmithChatHostedAllowed: Bool?
        public var lsUserId: String?
        public var organizationId: String?
        public var tenantId: String?
        public var userEmail: String?
        public var userId: String?

        public init(
            langsmithChatByokAllowed: Bool? = nil,
            langsmithChatHostedAllowed: Bool? = nil,
            lsUserId: String? = nil,
            organizationId: String? = nil,
            tenantId: String? = nil,
            userEmail: String? = nil,
            userId: String? = nil
        ) {
            self.langsmithChatByokAllowed = langsmithChatByokAllowed
            self.langsmithChatHostedAllowed = langsmithChatHostedAllowed
            self.lsUserId = lsUserId
            self.organizationId = organizationId
            self.tenantId = tenantId
            self.userEmail = userEmail
            self.userId = userId
        }
    }
}
