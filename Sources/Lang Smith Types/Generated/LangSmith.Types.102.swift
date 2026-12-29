public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSandboxListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.SandboxesSandboxResponse]?
        public var nextCursor: String?
        public var offset: Int64?
        public var sandboxes: [LangSmith.SandboxesSandboxResponse]?

        public init(items: [LangSmith.SandboxesSandboxResponse]? = nil, nextCursor: String? = nil, offset: Int64? = nil, sandboxes: [LangSmith.SandboxesSandboxResponse]? = nil) {
            self.items = items
            self.nextCursor = nextCursor
            self.offset = offset
            self.sandboxes = sandboxes
        }
    }
}
