public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentsToolsConfig: Hashable, Sendable, JSON.Coded {
        public var interruptConfig: JSON?
        public var tools: [LangSmith.AgentsToolSpec]?

        public init(interruptConfig: JSON? = nil, tools: [LangSmith.AgentsToolSpec]? = nil) {
            self.interruptConfig = interruptConfig
            self.tools = tools
        }
    }
}
