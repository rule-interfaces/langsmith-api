public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake)
    public struct TracerSessionsListSessionsV2Response: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.Session]
        public var nextCursor: String?

        public init(items: [LangSmith.Session], nextCursor: String? = nil) {
            self.items = items
            self.nextCursor = nextCursor
        }
    }
}
