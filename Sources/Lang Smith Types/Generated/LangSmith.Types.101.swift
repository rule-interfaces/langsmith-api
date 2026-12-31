public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesBatchDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var deleted: [String]?
        public var skipped: [LangSmith.SandboxesBatchDeleteSkipped]?

        public init(deleted: [String]? = nil, skipped: [LangSmith.SandboxesBatchDeleteSkipped]? = nil) {
            self.deleted = deleted
            self.skipped = skipped
        }
    }
}
