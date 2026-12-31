public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluatorsGetEvaluatorSpendResponse: Hashable, Sendable, JSON.Coded {
        public var groups: [LangSmith.EvaluatorsSpendGroup]?
        public var periodEnd: String?
        public var periodStart: String?

        public init(groups: [LangSmith.EvaluatorsSpendGroup]? = nil, periodEnd: String? = nil, periodStart: String? = nil) {
            self.groups = groups
            self.periodEnd = periodEnd
            self.periodStart = periodStart
        }
    }
}
