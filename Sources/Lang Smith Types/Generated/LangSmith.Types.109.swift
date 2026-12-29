public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesRegistryListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.SandboxesRegistryResponse]?
        public var nextCursor: String?
        public var offset: Int64?
        public var registries: [LangSmith.SandboxesRegistryResponse]?

        public init(items: [LangSmith.SandboxesRegistryResponse]? = nil, nextCursor: String? = nil, offset: Int64? = nil, registries: [LangSmith.SandboxesRegistryResponse]? = nil) {
            self.items = items
            self.nextCursor = nextCursor
            self.offset = offset
            self.registries = registries
        }
    }
}
