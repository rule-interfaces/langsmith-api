public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform {
    public struct AlertRule: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: String
        package let alertRuleId: String
    }
}

extension LangSmith.Path.V1.Platform {
    public func alertRule(_ sessionId: String, _ alertRuleId: String) -> LangSmith.Path.V1.Platform.AlertRule { .init(contract: contract, sessionId: sessionId, alertRuleId: alertRuleId) }
}

extension LangSmith.Path.V1.Platform.AlertRule {
    public func get() async throws(LangSmith.Failure) -> LangSmith.AlertsAlertRuleResponse { try await self.contract.v1.platform.alerts.get(sessionId: self.sessionId, alertRuleId: self.alertRuleId) }

    public func update(
        actions: [LangSmith.AlertsAlertActionBase]? = nil,
        mutedUntil: String? = nil,
        rule: LangSmith.AlertsAlertRuleBase? = nil,
        status: LangSmithContracts4.V1.Platform.Alerts.Request.Update.Status? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AlertsUpdateAlertRuleResponse {
        try await self.contract.v1.platform.alerts.update(
            sessionId: self.sessionId,
            alertRuleId: self.alertRuleId,
            LangSmithContracts4.V1.Platform.Alerts.Request.Update(actions: actions, mutedUntil: mutedUntil, rule: rule, status: status)
        )
    }

    public func delete() async throws(LangSmith.Failure) -> [String: String] { try await self.contract.v1.platform.alerts.delete(sessionId: self.sessionId, alertRuleId: self.alertRuleId) }
}
