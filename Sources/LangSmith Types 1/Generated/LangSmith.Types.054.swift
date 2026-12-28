public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaygroundSavedOptions: Hashable, Sendable, JSON.Coded {
        public var requestsPerSecond: Int64?

        public init(requestsPerSecond: Int64? = nil) {
            self.requestsPerSecond = requestsPerSecond
        }
    }
}
