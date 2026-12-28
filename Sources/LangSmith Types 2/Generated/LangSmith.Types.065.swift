public import JSON
public import JSON_Macros
public import LangSmith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitsCreateCommitResponse: Hashable, Sendable, JSON.Coded {
        public var commit: LangSmith.CommitsCommitWithLookups?

        public init(commit: LangSmith.CommitsCommitWithLookups? = nil) {
            self.commit = commit
        }
    }
}
