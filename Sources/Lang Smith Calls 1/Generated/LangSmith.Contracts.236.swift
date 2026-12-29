public import JSON
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Public.Version {
    public struct MessageJson: Sendable {
        package let contract: LangSmithContracts.API
        package let version: String
    }
}

extension LangSmith.Path.V1.Public.Version {
    public var messageJson: LangSmith.Path.V1.Public.Version.MessageJson { .init(contract: contract, version: version) }
}

extension LangSmith.Path.V1.Public.Version.MessageJson {
    public func get() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.`public`.schemas.messageJson.get(version: self.version) }
}
