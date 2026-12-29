public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryCommitResponse: Hashable, Sendable, JSON.Coded {
        public var commit: LangSmith.DirectoryCommitInfo?

        public init(commit: LangSmith.DirectoryCommitInfo? = nil) {
            self.commit = commit
        }
    }
}
