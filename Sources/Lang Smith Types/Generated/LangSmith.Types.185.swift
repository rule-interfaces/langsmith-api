public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiGitMountSpec: Hashable, Sendable, JSON.Coded {
        public var remoteUrl: String
        public var ref: LangSmith.SandboxapiGitMountRefSpec?
        public var refreshIntervalSeconds: Int64?

        public init(remoteUrl: String, ref: LangSmith.SandboxapiGitMountRefSpec? = nil, refreshIntervalSeconds: Int64? = nil) {
            self.remoteUrl = remoteUrl
            self.ref = ref
            self.refreshIntervalSeconds = refreshIntervalSeconds
        }
    }
}
