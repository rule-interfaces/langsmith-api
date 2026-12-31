public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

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
