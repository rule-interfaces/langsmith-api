public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake)
    public struct EndusersListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.EndusersUser]
        public var nextCursor: String?

        public init(items: [LangSmith.EndusersUser], nextCursor: String? = nil) {
            self.items = items
            self.nextCursor = nextCursor
        }
    }
}
