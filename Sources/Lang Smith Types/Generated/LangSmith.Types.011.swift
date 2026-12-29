public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake)
    public struct ListAuditLogsOCSFResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.OCSFApiActivity]
        public var nextCursor: String?
        public var cursor: String?

        public init(items: [LangSmith.OCSFApiActivity], nextCursor: String? = nil, cursor: String? = nil) {
            self.items = items
            self.nextCursor = nextCursor
            self.cursor = cursor
        }
    }
}
