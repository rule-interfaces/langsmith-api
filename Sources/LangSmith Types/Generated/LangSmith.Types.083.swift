public import JSON
public import JSON_Macros
public import LangSmith_Types_1
public import LangSmith_Types_2

extension LangSmith {
    @Coded(keys: .snake)
    public struct UsersListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.UsersUser]
        public var nextCursor: String?

        public init(items: [LangSmith.UsersUser], nextCursor: String? = nil) {
            self.items = items
            self.nextCursor = nextCursor
        }
    }
}
