public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesExecStreamExit: Hashable, Sendable, JSON.Coded {
        public var exitCode: Int64?

        public init(exitCode: Int64? = nil) {
            self.exitCode = exitCode
        }
    }
}
