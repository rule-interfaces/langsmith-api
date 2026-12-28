import LangSmith_Contracts_1
public import LangSmith_Types
public import LangSmith_Types_1

extension LangSmith.Path.V1.Info {
    public struct Health: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Info {
    public var health: LangSmith.Path.V1.Info.Health { .init(contract: contract) }
}

extension LangSmith.Path.V1.Info.Health {
    public func get() async throws(LangSmith.Failure) -> LangSmith.HealthInfoGetResponse { try await self.contract.v1.info.health.get() }
}
