public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSaveOverviewResponse: Hashable, Sendable, JSON.Coded {
        public var commitHash: String?
        public var sessionAgentOverviewRepoId: String?

        public init(commitHash: String? = nil, sessionAgentOverviewRepoId: String? = nil) {
            self.commitHash = commitHash
            self.sessionAgentOverviewRepoId = sessionAgentOverviewRepoId
        }
    }
}
