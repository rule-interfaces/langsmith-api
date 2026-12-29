public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCommentsResponse: Hashable, Sendable, JSON.Coded {
        public var comments: [LangSmith.Comment]
        public var total: Int64

        public init(comments: [LangSmith.Comment], total: Int64) {
            self.comments = comments
            self.total = total
        }
    }
}
