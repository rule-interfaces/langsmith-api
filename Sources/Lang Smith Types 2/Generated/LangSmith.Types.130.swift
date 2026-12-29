public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesExecResponse: Hashable, Sendable, JSON.Coded {
        public var exitCode: Int64?
        public var stderr: String?
        public var stdout: String?

        public init(exitCode: Int64? = nil, stderr: String? = nil, stdout: String? = nil) {
            self.exitCode = exitCode
            self.stderr = stderr
            self.stdout = stdout
        }
    }
}
