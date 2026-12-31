public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertsListAlertRulesResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.AlertsAlertRuleResponse]
        public var nextCursor: String?
        public var sessionAlertRules: [LangSmith.AlertsAlertRuleResponse]?
        public var total: Int64?

        public init(items: [LangSmith.AlertsAlertRuleResponse], nextCursor: String? = nil, sessionAlertRules: [LangSmith.AlertsAlertRuleResponse]? = nil, total: Int64? = nil) {
            self.items = items
            self.nextCursor = nextCursor
            self.sessionAlertRules = sessionAlertRules
            self.total = total
        }
    }
}
