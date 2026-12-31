public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRunsResponse: Hashable, Sendable, JSON.Coded {
        public var runs: [LangSmith.Run]
        public var cursors: [String: String?]
        public var searchCursors: [String: JSON]?
        public var parsedQuery: String?

        public init(runs: [LangSmith.Run], cursors: [String: String?], searchCursors: [String: JSON]? = nil, parsedQuery: String? = nil) {
            self.runs = runs
            self.cursors = cursors
            self.searchCursors = searchCursors
            self.parsedQuery = parsedQuery
        }
    }
}
