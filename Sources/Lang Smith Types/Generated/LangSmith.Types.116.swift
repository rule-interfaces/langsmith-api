public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiCommandHistoryOutputResponse: Hashable, Sendable, JSON.Coded {
        public var commandId: String?
        public var cursor: String?
        public var stderr: LangSmith.SandboxapiCommandHistoryOutputChunk?
        public var stdout: LangSmith.SandboxapiCommandHistoryOutputChunk?

        public init(commandId: String? = nil, cursor: String? = nil, stderr: LangSmith.SandboxapiCommandHistoryOutputChunk? = nil, stdout: LangSmith.SandboxapiCommandHistoryOutputChunk? = nil) {
            self.commandId = commandId
            self.cursor = cursor
            self.stderr = stderr
            self.stdout = stdout
        }
    }
}
