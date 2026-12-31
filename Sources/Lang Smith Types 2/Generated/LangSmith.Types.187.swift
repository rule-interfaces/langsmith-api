public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesAccessControl: Hashable, Sendable, JSON.Coded {
        public var allowList: [String]?
        public var denyList: [String]?

        public init(allowList: [String]? = nil, denyList: [String]? = nil) {
            self.allowList = allowList
            self.denyList = denyList
        }
    }
}
