public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesBatchDeleteSkipped: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var reason: String?

        public init(name: String? = nil, reason: String? = nil) {
            self.name = name
            self.reason = reason
        }
    }
}
