public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertsAlertRuleResponse: Hashable, Sendable, JSON.Coded {
        public var actions: [LangSmith.AlertsAlertAction]?
        public var rule: LangSmith.AlertsAlertRule?

        public init(actions: [LangSmith.AlertsAlertAction]? = nil, rule: LangSmith.AlertsAlertRule? = nil) {
            self.actions = actions
            self.rule = rule
        }
    }
}
