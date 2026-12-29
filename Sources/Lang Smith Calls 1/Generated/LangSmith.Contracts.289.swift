import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.UsageLimits {
    public struct Org: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.UsageLimits {
    public var org: LangSmith.Path.V1.UsageLimits.Org { .init(contract: contract) }
}

extension LangSmith.Path.V1.UsageLimits.Org {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.UsageLimit] { try await self.contract.v1.usageLimits.org.list() }
}
