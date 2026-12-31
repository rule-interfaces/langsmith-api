public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake)
    public struct RunsanalyticsQueryUsersResponse: Hashable, Sendable, JSON.Coded {
        public var isPartial: Bool
        public var items: [LangSmith.RunsanalyticsProjectUser]
        public var nextCursor: String?

        public init(isPartial: Bool, items: [LangSmith.RunsanalyticsProjectUser], nextCursor: String? = nil) {
            self.isPartial = isPartial
            self.items = items
            self.nextCursor = nextCursor
        }
    }
}
