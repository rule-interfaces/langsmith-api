public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListReposResponse: Hashable, Sendable, JSON.Coded {
        public var repos: [LangSmith.RepoWithLookups]
        public var total: Int64
        public var nextCursor: String?

        public init(repos: [LangSmith.RepoWithLookups], total: Int64, nextCursor: String? = nil) {
            self.repos = repos
            self.total = total
            self.nextCursor = nextCursor
        }
    }
}
