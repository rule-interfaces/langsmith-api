public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimScimTokenResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var createdBy: String?
        public var description: String?
        public var id: String?
        public var lastUsedAt: String?
        public var revokedAt: String?
        public var shortToken: String?
        public var updatedAt: String?

        public init(
            createdAt: String? = nil,
            createdBy: String? = nil,
            description: String? = nil,
            id: String? = nil,
            lastUsedAt: String? = nil,
            revokedAt: String? = nil,
            shortToken: String? = nil,
            updatedAt: String? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.id = id
            self.lastUsedAt = lastUsedAt
            self.revokedAt = revokedAt
            self.shortToken = shortToken
            self.updatedAt = updatedAt
        }
    }
}
