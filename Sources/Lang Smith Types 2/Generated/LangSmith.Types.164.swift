public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorsSpendGroup: Hashable, Sendable, JSON.Coded {
        public var datasetId: String?
        public var datasetName: String?
        public var days: [LangSmith.EvaluatorsSpendDay]?
        public var evaluatorId: String?
        public var evaluatorName: String?
        public var prevTotalSpendUsd: Double?
        public var prevTotalTraceCount: Int64?
        public var runRuleId: String?
        public var runRuleName: String?
        public var sessionId: String?
        public var sessionName: String?
        public var spendLimit: LangSmith.EvaluatorsSpendLimit?
        public var totalSpendUsd: Double?
        public var totalTraceCount: Int64?

        public init(
            datasetId: String? = nil,
            datasetName: String? = nil,
            days: [LangSmith.EvaluatorsSpendDay]? = nil,
            evaluatorId: String? = nil,
            evaluatorName: String? = nil,
            prevTotalSpendUsd: Double? = nil,
            prevTotalTraceCount: Int64? = nil,
            runRuleId: String? = nil,
            runRuleName: String? = nil,
            sessionId: String? = nil,
            sessionName: String? = nil,
            spendLimit: LangSmith.EvaluatorsSpendLimit? = nil,
            totalSpendUsd: Double? = nil,
            totalTraceCount: Int64? = nil
        ) {
            self.datasetId = datasetId
            self.datasetName = datasetName
            self.days = days
            self.evaluatorId = evaluatorId
            self.evaluatorName = evaluatorName
            self.prevTotalSpendUsd = prevTotalSpendUsd
            self.prevTotalTraceCount = prevTotalTraceCount
            self.runRuleId = runRuleId
            self.runRuleName = runRuleName
            self.sessionId = sessionId
            self.sessionName = sessionName
            self.spendLimit = spendLimit
            self.totalSpendUsd = totalSpendUsd
            self.totalTraceCount = totalTraceCount
        }
    }
}
