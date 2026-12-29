public import JSON
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.Tools.Id {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let id: String
    }
}

extension LangSmith.Path.V1.Platform.Tools.Id {
    public func callAsFunction(_ id: String) -> LangSmith.Path.V1.Platform.Tools.Id.Item { .init(contract: contract, id: id) }
}

extension LangSmith.Path.V1.Platform.Tools.Id.Item {
    public func get() async throws(LangSmith.Failure) -> LangSmith.ToolsTool { try await self.contract.v1.platform.tools.id.get(id: self.id) }

    public func update(
        description: String? = nil,
        enabled: Bool? = nil,
        metadata: JSON? = nil,
        name: String? = nil,
        parameters: JSON? = nil,
        returns: JSON? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ToolsTool {
        try await self.contract.v1.platform.tools.id.update(
            id: self.id,
            LangSmithContracts4.V1.Platform.Tools.Id.Request.Update(description: description, enabled: enabled, metadata: metadata, name: name, parameters: parameters, returns: returns)
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.platform.tools.id.delete(id: self.id) }
}
