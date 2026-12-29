import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform {
    public struct Alerts: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var alerts: LangSmith.Path.V1.Platform.Alerts { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.Alerts {
    public func get(
        actionTarget: [String]? = nil,
        cursor: String? = nil,
        hasSuspendedActions: Bool? = nil,
        limit: Int64? = nil,
        nameContains: String? = nil,
        offset: Int64? = nil,
        pageSize: Int64? = nil,
        sessionId: [String]? = nil,
        tagValueId: [String]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AlertsListAlertRulesResponse {
        try await self.contract.v1.platform.alerts.get(
            LangSmithContracts4.V1.Platform.Alerts.Request.GetQuery(
                actionTarget: actionTarget,
                cursor: cursor,
                hasSuspendedActions: hasSuspendedActions,
                limit: limit,
                nameContains: nameContains,
                offset: offset,
                pageSize: pageSize,
                sessionId: sessionId,
                tagValueId: tagValueId
            )
        )
    }
}
