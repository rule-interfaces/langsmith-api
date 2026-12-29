public import JSON
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform {
    public struct Tool: Sendable {
        package let contract: LangSmithContracts.API
        package let handle: String
    }
}

extension LangSmith.Path.V1.Platform {
    public func tool(_ handle: String) -> LangSmith.Path.V1.Platform.Tool { .init(contract: contract, handle: handle) }
}

extension LangSmith.Path.V1.Platform.Tool {
    public func get() async throws(LangSmith.Failure) -> LangSmith.ToolsTool { try await self.contract.v1.platform.tools.get(handle: self.handle) }

    public func update(
        description: String? = nil,
        enabled: Bool? = nil,
        metadata: JSON? = nil,
        name: String? = nil,
        parameters: JSON? = nil,
        returns: JSON? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ToolsTool {
        try await self.contract.v1.platform.tools.update(
            handle: self.handle,
            LangSmithContracts4.V1.Platform.Tools.Request.Update(description: description, enabled: enabled, metadata: metadata, name: name, parameters: parameters, returns: returns)
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.platform.tools.delete(handle: self.handle) }
}
