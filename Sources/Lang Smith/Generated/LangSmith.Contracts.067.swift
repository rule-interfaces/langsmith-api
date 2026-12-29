public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Fleet {
    public struct Secret: Sendable {
        package let contract: LangSmithContracts.API
        package let name: String
    }
}

extension LangSmith.Path.V1.Fleet {
    public func secret(_ name: String) -> LangSmith.Path.V1.Fleet.Secret { .init(contract: contract, name: name) }
}

extension LangSmith.Path.V1.Fleet.Secret {
    public func replace(value: String? = nil) async throws(LangSmith.Failure) {
        try await self.contract.v1.fleet.secrets.replace(name: self.name, LangSmithContracts4.V1.Fleet.Secrets.Request.Replace(value: value))
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.fleet.secrets.delete(name: self.name) }
}
