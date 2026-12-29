public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesGrepResponse: Hashable, Sendable, JSON.Coded {
        public var matches: [LangSmith.SandboxapiGrepMatch]?
        public var truncated: Bool?

        public init(matches: [LangSmith.SandboxapiGrepMatch]? = nil, truncated: Bool? = nil) {
            self.matches = matches
            self.truncated = truncated
        }
    }
}
