import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Alerts {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: String
    }
}

extension LangSmith.Path.V1.Platform.Alerts {
    public func callAsFunction(_ sessionId: String) -> LangSmith.Path.V1.Platform.Alerts.Item { .init(contract: contract, sessionId: sessionId) }
}

extension LangSmith.Path.V1.Platform.Alerts.Item {
    public func create(actions: [LangSmith.AlertsAlertActionBase], rule: LangSmith.AlertsAlertRuleBase) async throws(LangSmith.Failure) -> LangSmith.AlertsAlertRuleResponse {
        try await self.contract.v1.platform.alerts.create(sessionId: self.sessionId, LangSmithContracts4.V1.Platform.Alerts.Request.Create(actions: actions, rule: rule))
    }

    public func test(actions: [LangSmith.AlertsAlertActionBase], rule: LangSmith.AlertsAlertRuleBase) async throws(LangSmith.Failure) -> [String: String] {
        try await self.contract.v1.platform.alerts.test(sessionId: self.sessionId, LangSmithContracts4.V1.Platform.Alerts.Request.Test(actions: actions, rule: rule))
    }
}
