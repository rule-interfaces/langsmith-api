public import JSON
import LangSmith_Contracts_2
public import LangSmith_Types

extension LangSmith.Path.V1.Public.Version {
    public struct TooldefJson: Sendable {
        package let contract: LangSmithContracts.API
        package let version: String
    }
}

extension LangSmith.Path.V1.Public.Version {
    public var tooldefJson: LangSmith.Path.V1.Public.Version.TooldefJson { .init(contract: contract, version: version) }
}

extension LangSmith.Path.V1.Public.Version.TooldefJson {
    public func get() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.`public`.schemas.tooldefJson.get(version: self.version) }
}
