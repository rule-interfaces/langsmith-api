import LangSmith_Contracts_1
public import LangSmith_Types
public import LangSmith_Types_2

extension LangSmith.Path.V1.Workspaces.Current {
    public struct UsageLimits: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Workspaces.Current {
    public var usageLimits: LangSmith.Path.V1.Workspaces.Current.UsageLimits { .init(contract: contract) }
}

extension LangSmith.Path.V1.Workspaces.Current.UsageLimits {
    public func get() async throws(LangSmith.Failure) -> LangSmith.TenantUsageLimitInfo { try await self.contract.v1.workspaces.current.usageLimits.get() }
}
