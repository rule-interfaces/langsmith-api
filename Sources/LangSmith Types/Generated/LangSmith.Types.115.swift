public import JSON
public import JSON_Macros
public import LangSmith_Types_1
public import LangSmith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiCommandHistoryQueryResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.SandboxapiCommandHistory]?
        public var nextCursor: String?
        public var tailCursor: String?
        public var tailOverflow: Bool?

        public init(items: [LangSmith.SandboxapiCommandHistory]? = nil, nextCursor: String? = nil, tailCursor: String? = nil, tailOverflow: Bool? = nil) {
            self.items = items
            self.nextCursor = nextCursor
            self.tailCursor = tailCursor
            self.tailOverflow = tailOverflow
        }
    }
}
