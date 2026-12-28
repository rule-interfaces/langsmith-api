public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentsAgentOptions: Hashable, Sendable, JSON.Coded {
        public var traceInputsOutputs: Bool?
        public var userTimezone: String?

        public init(traceInputsOutputs: Bool? = nil, userTimezone: String? = nil) {
            self.traceInputsOutputs = traceInputsOutputs
            self.userTimezone = userTimezone
        }
    }
}
