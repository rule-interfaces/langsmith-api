public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRepoResponse: Hashable, Sendable, JSON.Coded {
        public var repo: LangSmith.RepoWithLookups

        public init(repo: LangSmith.RepoWithLookups) {
            self.repo = repo
        }
    }
}

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRepoResponse: Hashable, Sendable, JSON.Coded {
        public var repo: LangSmith.RepoWithLookups

        public init(repo: LangSmith.RepoWithLookups) {
            self.repo = repo
        }
    }
}
