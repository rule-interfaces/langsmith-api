public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgDefaultMonthlyTraceLimit: Hashable, Sendable, JSON.Coded {
        public var limitValue: Int64?
        public var alertThresholds: [LangSmith.AlertThreshold]?

        public init(limitValue: Int64? = nil, alertThresholds: [LangSmith.AlertThreshold]? = nil) {
            self.limitValue = limitValue
            self.alertThresholds = alertThresholds
        }
    }
}
