public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TracerSessionsAgentVersionResponse: Hashable, Sendable, JSON.Coded {
        public var commitSha: String?
        public var firstSeenAt: String?

        public init(commitSha: String? = nil, firstSeenAt: String? = nil) {
            self.commitSha = commitSha
            self.firstSeenAt = firstSeenAt
        }
    }
}
