public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSandboxMountConfig: Hashable, Sendable, JSON.Coded {
        public var auth: LangSmith.SandboxesSandboxMountAuthConfig?
        public var mounts: [LangSmith.SandboxapiMountSpec]?

        public init(auth: LangSmith.SandboxesSandboxMountAuthConfig? = nil, mounts: [LangSmith.SandboxapiMountSpec]? = nil) {
            self.auth = auth
            self.mounts = mounts
        }
    }
}
