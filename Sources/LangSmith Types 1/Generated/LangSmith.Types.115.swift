public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OauthUserinfoResponse: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var emailVerified: Bool?
        public var lsOrgId: String?
        public var lsOrgName: String?
        public var name: String?
        public var picture: String?
        public var sub: String?

        public init(email: String? = nil, emailVerified: Bool? = nil, lsOrgId: String? = nil, lsOrgName: String? = nil, name: String? = nil, picture: String? = nil, sub: String? = nil) {
            self.email = email
            self.emailVerified = emailVerified
            self.lsOrgId = lsOrgId
            self.lsOrgName = lsOrgName
            self.name = name
            self.picture = picture
            self.sub = sub
        }
    }
}
