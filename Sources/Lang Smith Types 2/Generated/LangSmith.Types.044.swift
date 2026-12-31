public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPublicDatasetRunsResponse: Hashable, Sendable, JSON.Coded {
        public var runs: [LangSmith.RunPublicDataset]
        public var cursors: [String: String?]
        public var parsedQuery: String?

        public init(runs: [LangSmith.RunPublicDataset], cursors: [String: String?], parsedQuery: String? = nil) {
            self.runs = runs
            self.cursors = cursors
            self.parsedQuery = parsedQuery
        }
    }
}
