public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentTargetAuthInput: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]?

        public init(headers: [String: String]? = nil) {
            self.headers = headers
        }
    }
}
