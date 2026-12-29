import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.UsageLimits.Org {
    public struct Default: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.UsageLimits.Org {
    public var `default`: LangSmith.Path.V1.UsageLimits.Org.Default { .init(contract: contract) }
}

extension LangSmith.Path.V1.UsageLimits.Org.Default {
    public func get() async throws(LangSmith.Failure) -> LangSmith.OrgDefaultMonthlyTraceLimit { try await self.contract.v1.usageLimits.org.`default`.get() }

    public func replace(limitValue: Int64, applyTo: String? = nil, alertThresholds: [LangSmith.AlertThreshold]? = nil) async throws(LangSmith.Failure) -> LangSmith.OrgDefaultMonthlyTraceLimit {
        try await self.contract.v1.usageLimits.org.`default`.replace(
            LangSmithContracts3.V1.UsageLimits.Org.Default.Request.Replace(limitValue: limitValue, applyTo: applyTo, alertThresholds: alertThresholds)
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.usageLimits.org.`default`.delete() }
}
