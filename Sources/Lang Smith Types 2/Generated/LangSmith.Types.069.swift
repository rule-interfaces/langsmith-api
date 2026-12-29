public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertsUpdateAlertRuleResponse: Hashable, Sendable, JSON.Coded {
        public var actions: [LangSmith.AlertsAlertAction]?
        public var message: String?
        public var rule: LangSmith.AlertsAlertRule?

        public init(actions: [LangSmith.AlertsAlertAction]? = nil, message: String? = nil, rule: LangSmith.AlertsAlertRule? = nil) {
            self.actions = actions
            self.message = message
            self.rule = rule
        }
    }
}
