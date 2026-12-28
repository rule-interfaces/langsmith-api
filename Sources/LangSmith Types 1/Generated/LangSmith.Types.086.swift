public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorsUpdateLLMEvaluatorRequest: Hashable, Sendable, JSON.Coded {
        public var commitHashOrTag: String?
        public var numFewShotExamples: Int64?
        public var playgroundSettingsId: String?
        public var promptRepoHandle: String?
        public var useCorrectionsDataset: Bool?
        public var variableMapping: JSON?

        public init(
            commitHashOrTag: String? = nil,
            numFewShotExamples: Int64? = nil,
            playgroundSettingsId: String? = nil,
            promptRepoHandle: String? = nil,
            useCorrectionsDataset: Bool? = nil,
            variableMapping: JSON? = nil
        ) {
            self.commitHashOrTag = commitHashOrTag
            self.numFewShotExamples = numFewShotExamples
            self.playgroundSettingsId = playgroundSettingsId
            self.promptRepoHandle = promptRepoHandle
            self.useCorrectionsDataset = useCorrectionsDataset
            self.variableMapping = variableMapping
        }
    }
}
