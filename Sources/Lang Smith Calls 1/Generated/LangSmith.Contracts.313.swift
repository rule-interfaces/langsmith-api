import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Hub {
    public struct Environment: Sendable {
        package let contract: LangSmithContracts.API
        package let id: String
    }
}

extension LangSmith.Path.V1.Hub {
    public func environment(_ id: String) -> LangSmith.Path.V1.Hub.Environment { .init(contract: contract, id: id) }
}

extension LangSmith.Path.V1.Hub.Environment {
    public func update(environments: [LangSmith.HubEnvironmentsEnvironmentEntry]) async throws(LangSmith.Failure) -> LangSmith.HubEnvironmentsHubEnvironmentsModel {
        try await self.contract.v1.hub.environments.update(id: self.id, LangSmithContracts3.V1.Hub.Environments.Request.Update(environments: environments))
    }

    public func delete() async throws(LangSmith.Failure) -> [String: String] { try await self.contract.v1.hub.environments.delete(id: self.id) }
}
