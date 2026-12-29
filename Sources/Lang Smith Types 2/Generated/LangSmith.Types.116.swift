public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiRunConfig: Hashable, Sendable, JSON.Coded {
        public var envVars: [String: String]?
        public var user: String?
        public var workDir: String?

        public init(envVars: [String: String]? = nil, user: String? = nil, workDir: String? = nil) {
            self.envVars = envVars
            self.user = user
            self.workDir = workDir
        }
    }
}
