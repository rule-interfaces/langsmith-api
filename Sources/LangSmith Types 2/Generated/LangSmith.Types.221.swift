public import JSON
public import JSON_Macros
public import LangSmith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiContextHubMountSpec: Hashable, Sendable, JSON.Coded {
        public var repo: String
        public var initialPullOnly: Bool?

        public init(repo: String, initialPullOnly: Bool? = nil) {
            self.repo = repo
            self.initialPullOnly = initialPullOnly
        }
    }
}
