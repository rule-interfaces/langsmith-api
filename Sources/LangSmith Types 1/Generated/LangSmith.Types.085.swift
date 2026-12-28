public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorsCreateLLMEvaluatorRequest: Hashable, Sendable, JSON.Coded {
        public var commitHashOrTag: String?
        public var playgroundSettingsId: String?
        public var promptRepoHandle: String?
        public var variableMapping: JSON?

        public init(commitHashOrTag: String? = nil, playgroundSettingsId: String? = nil, promptRepoHandle: String? = nil, variableMapping: JSON? = nil) {
            self.commitHashOrTag = commitHashOrTag
            self.playgroundSettingsId = playgroundSettingsId
            self.promptRepoHandle = promptRepoHandle
            self.variableMapping = variableMapping
        }
    }
}
