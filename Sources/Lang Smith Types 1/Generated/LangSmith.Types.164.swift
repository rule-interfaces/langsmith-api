public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgsSCIMGroup: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var name: String?

        public init(createdAt: String? = nil, name: String? = nil) {
            self.createdAt = createdAt
            self.name = name
        }
    }
}
