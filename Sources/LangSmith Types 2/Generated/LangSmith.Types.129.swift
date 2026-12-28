public import JSON
public import JSON_Macros
public import LangSmith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesExecStreamStdinResponse: Hashable, Sendable, JSON.Coded {
        public var stdinReceived: Int64?

        public init(stdinReceived: Int64? = nil) {
            self.stdinReceived = stdinReceived
        }
    }
}
