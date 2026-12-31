public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentsSubagentSpec: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var instructions: String?
        public var model: LangSmith.AgentsAgentModel?
        public var name: String?
        public var systemPrompt: String?
        public var tools: LangSmith.AgentsToolsConfig?

        public init(
            description: String? = nil,
            instructions: String? = nil,
            model: LangSmith.AgentsAgentModel? = nil,
            name: String? = nil,
            systemPrompt: String? = nil,
            tools: LangSmith.AgentsToolsConfig? = nil
        ) {
            self.description = description
            self.instructions = instructions
            self.model = model
            self.name = name
            self.systemPrompt = systemPrompt
            self.tools = tools
        }
    }
}
