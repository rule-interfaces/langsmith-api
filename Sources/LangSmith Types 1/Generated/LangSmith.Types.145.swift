public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorsLLMEvaluator: Hashable, Sendable, JSON.Coded {
        public var annotationQueueId: String?
        public var commitHashOrTag: String?
        public var correctionsDatasetId: String?
        public var evaluatorId: String?
        public var numFewShotExamples: Int64?
        public var playgroundSettingsId: String?
        public var promptId: String?
        public var promptRepoHandle: String?
        public var useCorrectionsDataset: Bool?
        public var variableMapping: JSON?

        public init(
            annotationQueueId: String? = nil,
            commitHashOrTag: String? = nil,
            correctionsDatasetId: String? = nil,
            evaluatorId: String? = nil,
            numFewShotExamples: Int64? = nil,
            playgroundSettingsId: String? = nil,
            promptId: String? = nil,
            promptRepoHandle: String? = nil,
            useCorrectionsDataset: Bool? = nil,
            variableMapping: JSON? = nil
        ) {
            self.annotationQueueId = annotationQueueId
            self.commitHashOrTag = commitHashOrTag
            self.correctionsDatasetId = correctionsDatasetId
            self.evaluatorId = evaluatorId
            self.numFewShotExamples = numFewShotExamples
            self.playgroundSettingsId = playgroundSettingsId
            self.promptId = promptId
            self.promptRepoHandle = promptRepoHandle
            self.useCorrectionsDataset = useCorrectionsDataset
            self.variableMapping = variableMapping
        }
    }
}
