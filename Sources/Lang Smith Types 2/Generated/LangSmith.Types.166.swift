public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorsEvaluatorRunRule: Hashable, Sendable, JSON.Coded {
        public var correctionsDatasetId: String?
        public var datasetId: String?
        public var datasetName: String?
        public var feedbackKeyFallback: String?
        public var groupBy: String?
        public var id: String?
        public var numFewShotExamples: Int64?
        public var sessionId: String?
        public var sessionName: String?
        public var spendLimit: LangSmith.EvaluatorsSpendLimit?
        public var spendUsd: Double?
        public var traceCount: Int64?
        public var useCorrectionsDataset: Bool?

        public init(
            correctionsDatasetId: String? = nil,
            datasetId: String? = nil,
            datasetName: String? = nil,
            feedbackKeyFallback: String? = nil,
            groupBy: String? = nil,
            id: String? = nil,
            numFewShotExamples: Int64? = nil,
            sessionId: String? = nil,
            sessionName: String? = nil,
            spendLimit: LangSmith.EvaluatorsSpendLimit? = nil,
            spendUsd: Double? = nil,
            traceCount: Int64? = nil,
            useCorrectionsDataset: Bool? = nil
        ) {
            self.correctionsDatasetId = correctionsDatasetId
            self.datasetId = datasetId
            self.datasetName = datasetName
            self.feedbackKeyFallback = feedbackKeyFallback
            self.groupBy = groupBy
            self.id = id
            self.numFewShotExamples = numFewShotExamples
            self.sessionId = sessionId
            self.sessionName = sessionName
            self.spendLimit = spendLimit
            self.spendUsd = spendUsd
            self.traceCount = traceCount
            self.useCorrectionsDataset = useCorrectionsDataset
        }
    }
}
