import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Hub {
    public struct Environments: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Hub {
    public var environments: LangSmith.Path.V1.Hub.Environments { .init(contract: contract) }
}

extension LangSmith.Path.V1.Hub.Environments {
    public func get() async throws(LangSmith.Failure) -> LangSmith.HubEnvironmentsHubEnvironmentsModel { try await self.contract.v1.hub.environments.get() }

    public func create(environments: [LangSmith.HubEnvironmentsEnvironmentEntry]) async throws(LangSmith.Failure) -> LangSmith.HubEnvironmentsHubEnvironmentsModel {
        try await self.contract.v1.hub.environments.create(LangSmithContracts3.V1.Hub.Environments.Request.Create(environments: environments))
    }
}
