public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupabaseAttributeMapping: Hashable, Sendable, JSON.Coded {
        public var keys: [String: LangSmith.SupabaseAttributeMappingKey]?

        public init(keys: [String: LangSmith.SupabaseAttributeMappingKey]? = nil) {
            self.keys = keys
        }
    }
}

extension LangSmith {
    @Coded(keys: .snake)
    public struct TracingKeyListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.APIKeyGetResponse]
        public var nextCursor: String?

        public init(items: [LangSmith.APIKeyGetResponse], nextCursor: String? = nil) {
            self.items = items
            self.nextCursor = nextCursor
        }
    }
}
