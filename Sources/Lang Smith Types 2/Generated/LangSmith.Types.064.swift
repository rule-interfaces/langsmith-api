public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitsListCommitsResponse: Hashable, Sendable, JSON.Coded {
        public var commits: [LangSmith.CommitsCommitWithLookups]?
        public var nextCursor: String?
        public var total: Int64?

        public init(commits: [LangSmith.CommitsCommitWithLookups]? = nil, nextCursor: String? = nil, total: Int64? = nil) {
            self.commits = commits
            self.nextCursor = nextCursor
            self.total = total
        }
    }
}
